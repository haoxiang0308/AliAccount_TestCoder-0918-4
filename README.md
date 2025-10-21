# Angular HTTP Service

Этот проект содержит Angular-сервис для выполнения HTTP-запросов.

## Файлы проекта

1. `random_http_service_123.ts` - Основной сервис для HTTP-запросов
2. `example_component_using_service.ts` - Пример компонента, использующего сервис
3. `app_module_example.ts` - Пример модуля с необходимыми импортами

## Использование

Для использования сервиса в вашем Angular-приложении:

1. Убедитесь, что в вашем модуле импортирован `HttpClientModule`
2. Используйте `RandomHttpService` для выполнения HTTP-запросов

Пример:
```typescript
// В компоненте
this.httpService.getData('users').subscribe(users => {
  console.log(users);
});
```

## Функциональность

- `getData<T>(endpoint: string)` - GET-запрос к API
- `postData<T>(endpoint: string, data: any)` - POST-запрос к API
- `getDataWithParams<T>(endpoint: string, params: any)` - GET-запрос с параметрами