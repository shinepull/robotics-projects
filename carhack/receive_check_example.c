/*
 * 프로젝트에서 사용한 수신 상태 검사 기준을 보여주는 독립 예제.
 * 테스트 값은 아래에서 직접 만든 가상의 수신 결과다.
 */
#include <assert.h>
#include <stdbool.h>
#include <stddef.h>

enum receive_state {
    WAITING,
    RECEIVING,
    BUFFER_FULL
};

struct receive_result {
    bool success;
    bool complete;
    bool streaming;
    size_t written;
    enum receive_state state;
};

static bool receive_result_is_consistent(struct receive_result result,
                                         size_t output_capacity)
{
    /* 실패 반환에서는 출력 필드가 유효하다고 가정하지 않는다. */
    if (!result.success)
        return true;

    if (result.written > output_capacity)
        return false;

    if (result.complete)
        return !result.streaming && result.state == WAITING;

    return result.streaming &&
           (result.state == RECEIVING || result.state == BUFFER_FULL);
}

int main(void)
{
    const struct receive_result finished = { true, true, false, 4, WAITING };
    const struct receive_result ongoing = { true, false, true, 8, RECEIVING };
    const struct receive_result oversized = { true, false, true, 9, RECEIVING };
    const struct receive_result still_active = { true, true, true, 4, WAITING };

    assert(receive_result_is_consistent(finished, 8));
    assert(receive_result_is_consistent(ongoing, 8));
    assert(!receive_result_is_consistent(oversized, 8));
    assert(!receive_result_is_consistent(still_active, 8));

    return 0;
}
