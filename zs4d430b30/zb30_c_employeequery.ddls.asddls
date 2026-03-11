@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Use Associations in Path Expressions'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZB30_C_EMPLOYEEQUERY as select from ZB30_R_EMPLOYEE
{
    key EmployeeId,
    FirstName,
    LastName,
    DepartmentId,
    
    /* Associations */
    _Department,
    _Department.Description as DD,
//    _Department._Assistant.FirstName as AssistantName,

    // full name으로 출력
    concat_with_space( _Department._Assistant.FirstName, _Department._Assistant.LastName, 1 ) as AssistantFullName,
    
    // 날짜간 사이 일수 계산
    division(dats_days_between( EntryDate, $session.system_date ), 365, 1)  as CompanyAffiliation,
    
    @EndUserText.label: 'Employee Role'
    case EmployeeId
         when _Department.HeadId  then 'H'
         when _Department.AssistantId then 'A'
         else ' '
    end as EmployeeRole,
    
    
    CurrencyCode,
    
    @Semantics.amount.currencyCode: 'CurrencyCode'
    @EndUserText.label: 'Annual Salary'
    AnnualSalary as AnnualSalary,
    
    @Semantics.amount.currencyCode: 'CurrencyCode'
    @EndUserText.label: 'Monthly Salary'
        cast ( cast( AnnualSalary as abap.fltp ) / 12.0 as abap.curr(15, 2) )  as MonthlySalary,
        
    cast('USD' as abap.cuky) as CurrencyCodeUSD,
    
    @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
    @EndUserText.label: 'Annual Salary Converted'
    currency_conversion( amount => AnnualSalary, 
        source_currency => CurrencyCode,  // 이건 원래 테이블에 있던거라 그냥 접근 가능
        target_currency => $projection.CurrencyCodeUSD, // 이건 내가 만든거니깐 projection에서 접근해야함 
        exchange_rate_date => $session.system_date ) as AnnualSalaryConverted,
        
    
        
    @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
    @EndUserText.label: 'Monthly Salary Converted'
    currency_conversion( amount => $projection.MonthlySalary, 
        source_currency => CurrencyCode,  // 이건 원래 테이블에 있던거라 그냥 접근 가능
        target_currency => $projection.CurrencyCodeUSD, // 이건 내가 만든거니깐 projection에서 접근해야함 
        exchange_rate_date => $session.system_date ) as MonthlySalaryConverted
    
}
