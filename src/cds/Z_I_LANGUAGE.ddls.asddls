/*
*======================================================================*
* CDS View       : Z_I_LANGUAGE
* Description    : Language Interface View EN only | ZDDE-000001
* DD ID          : ZDDE-000001
* FS ID          : ZFSE-000001
*----------------------------------------------------------------------*
* Modification Log:
* Date          | Developer      | Transport    | Description
* 2026-08-21    | amol.khake     | ZGHK000001   | Initial Creation
* 2026-08-21    | amol.khake     | ZGHK000002   | Removed DE language filter
* 2026-08-25    | automated-bot  | ZGHK000003   | Changed language filter from EN to DE
*======================================================================*
*/

@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Language Interface View EN only | ZDDE-000001'
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.usageType: {
    serviceQuality: #X,
    sizeCategory:   #S,
    dataClass:      #MASTER
}

define view entity Z_I_LANGUAGE
  as select from I_Language as Lang
    inner join   I_LanguageText as LangText
      on Lang.Language = LangText.Language

{
  key Lang.Language          as Language,
      LangText.Language      as TextLanguage,
      LangText.LanguageName  as LanguageName

}
where Lang.Language = 'DE'
