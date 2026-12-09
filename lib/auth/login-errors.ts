/** Map server login error codes to user-facing Chinese messages. */
export function loginErrorMessage(code?: string, fallback?: string): string {
  switch (code) {
    case 'INVALID_CREDENTIALS':
      return '用户名或密码错误，请确认大小写与位数';
    case 'RATE_LIMITED':
      return '尝试次数过多，请稍后再试';
    case 'FORBIDDEN':
      return '该账号没有管理后台权限';
    case 'INVALID_INPUT':
      return '请填写用户名和密码';
    case 'UNAUTHORIZED':
      return '登录状态已失效，请重新登录';
    default:
      if (fallback && fallback !== 'Invalid credentials') return fallback;
      return '登录失败，请稍后重试';
  }
}
