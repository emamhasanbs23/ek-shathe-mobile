// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'SafarNama';

  @override
  String get errorUnexpected => 'Algo salió mal';

  @override
  String get errorNetwork => 'Error de red. Verifica tu conexión.';

  @override
  String get errorUnauthorized => 'La sesión expiró. Inicia sesión de nuevo.';

  @override
  String get errorNotFound => 'No encontrado';

  @override
  String get errorTitle => 'Error';

  @override
  String get errorNoConnection => 'Sin conexión a internet. Verifica tu red.';

  @override
  String get errorTimeout => 'La solicitud tardó demasiado. Intenta de nuevo.';

  @override
  String get errorServer => 'Error del servidor. Intenta más tarde.';

  @override
  String get errorValidation => 'Validación fallida. Revisa tu información.';

  @override
  String get errorRateLimit => 'Demasiadas solicitudes. Espera un momento.';

  @override
  String get errorCancelled => 'La solicitud fue cancelada.';

  @override
  String get errorSerialization =>
      'No se pudo procesar la respuesta. Intenta de nuevo.';

  @override
  String get errorInvalidCredentials => 'Correo o contraseña inválidos';

  @override
  String get errorRequestFailed => 'La solicitud falló. Intenta de nuevo.';

  @override
  String get errorNoRefreshToken => 'Tu sesión expiró. Inicia sesión de nuevo.';

  @override
  String get errorLoginFailed => 'No se pudo iniciar sesión. Intenta de nuevo.';

  @override
  String get errorTokenRefreshFailed =>
      'No se pudo renovar tu sesión. Inicia sesión de nuevo.';

  @override
  String get errorLoadUserFailed =>
      'No se pudo cargar tu perfil. Intenta de nuevo.';

  @override
  String get errorLoginMissingUser =>
      'Inicio de sesión exitoso, pero no se pudo cargar tu perfil.';

  @override
  String get connectivityOffline => 'Estás sin conexión';

  @override
  String get connectivityRetry => 'Reintentar';

  @override
  String get loginTitle => 'Iniciar sesión';

  @override
  String get loginPasswordLabel => 'Contraseña';

  @override
  String get loginPasswordRequired => 'Ingresa tu contraseña';

  @override
  String get loginSubmit => 'Iniciar sesión';

  @override
  String get loginInvalidCredentials => 'Correo o contraseña inválidos';

  @override
  String get homeTitle => 'Inicio';

  @override
  String get homeWelcome => 'Bienvenido';

  @override
  String get logoutAction => 'Cerrar sesión';

  @override
  String get flavorLabel => 'Entorno';

  @override
  String get baseUrlLabel => 'URL base de la API';

  @override
  String get splashNoInternetTitle => 'No se puede conectar';

  @override
  String get splashNoInternetMessage =>
      'Verifica tu conexión a internet e intenta de nuevo.';

  @override
  String get splashErrorTitle => 'Algo salió mal';

  @override
  String get splashErrorMessage => 'Intenta de nuevo.';

  @override
  String get splashOkAction => 'Aceptar';

  @override
  String get splashForceUpdateTitle => 'Actualización requerida';

  @override
  String get splashForceUpdateMessage =>
      'Hay una nueva versión de SafarNama. Actualiza para continuar.';

  @override
  String get splashUpdateAvailableTitle => 'Actualización disponible';

  @override
  String get splashUpdateAvailableMessage =>
      'Hay una nueva versión de SafarNama. Actualiza ahora.';

  @override
  String get splashUpdateAction => 'Actualizar';

  @override
  String get splashLaterAction => 'Más tarde';

  @override
  String get loginEmailLabel => 'Correo';

  @override
  String get loginEmailRequired => 'Ingresa tu correo';

  @override
  String get loginCreateAccount => 'Crear cuenta';

  @override
  String get loginRememberMe => 'Recuérdame';

  @override
  String get loginWelcomeTitle => 'Bienvenido de nuevo';

  @override
  String get loginWelcomeSubtitle => 'Inicia sesión para continuar tu viaje';

  @override
  String get loginNoAccount => '¿No tienes cuenta?';

  @override
  String get registerTitle => 'Crear cuenta';

  @override
  String get registerNameLabel => 'Nombre completo';

  @override
  String get registerNameRequired => 'Ingresa tu nombre (mínimo 2 caracteres)';

  @override
  String get registerPasswordMin =>
      'La contraseña debe tener al menos 8 caracteres';

  @override
  String get registerSubmit => 'Registrarse';

  @override
  String get registerSubtitle => 'Únete y empieza a planear tus aventuras';

  @override
  String get registerPasswordHint => 'Mínimo 8 caracteres';

  @override
  String get registerHaveAccountPrefix => '¿Ya tienes cuenta?';

  @override
  String get registerHaveAccount => 'Inicia sesión';

  @override
  String get registerSuccess =>
      'Cuenta creada. Revisa tu correo para ver el código.';

  @override
  String get authEmailHint => 'tu@ejemplo.com';

  @override
  String get authNameHint => 'Tu nombre';

  @override
  String get loginPasswordHint => 'Escribe tu contraseña';

  @override
  String get registerPasswordPlaceholder => 'Crea una contraseña';

  @override
  String get tripsDiscoverTab => 'Explorar';

  @override
  String get tripsMyTripsTab => 'Mis viajes';

  @override
  String get notificationsTab => 'Avisos';

  @override
  String get profileTab => 'Perfil';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get notificationsEmpty => 'Aún no hay notificaciones.';

  @override
  String get notificationsMarkAllRead => 'Marcar todo leído';

  @override
  String get notificationsUnreadTab => 'No leídas';

  @override
  String get notificationsAllTab => 'Todas';

  @override
  String get notificationsUnreadEmptyTitle => '¡Todo al día!';

  @override
  String get notificationsUnreadEmptySubtitle =>
      'No tienes notificaciones sin leer.';

  @override
  String get tripsDiscoverTitle => 'Explorar viajes';

  @override
  String get tripsMyTripsTitle => 'Mis viajes';

  @override
  String get tripsCreateTitle => 'Crear viaje';

  @override
  String get tripsDetailTitle => 'Detalle del viaje';

  @override
  String get tripsDiscoverEmpty =>
      'No hay viajes abiertos con lugares. Desliza para actualizar o crea uno en Mis viajes.';

  @override
  String get tripsMyTripsEmpty =>
      'Aún no estás en ningún viaje. Toca + para crear uno.';

  @override
  String get tripsRetry => 'Reintentar';

  @override
  String get tripsDestinationLabel => 'Destino';

  @override
  String get tripsDestinationRequired => 'Ingresa un destino';

  @override
  String get tripsTitleLabel => 'Título (opcional)';

  @override
  String get tripsOriginLabel => 'Origen';

  @override
  String get tripsDescriptionLabel => 'Descripción (opcional)';

  @override
  String get tripsCapacityLabel => 'Capacidad';

  @override
  String get tripsCapacityMin => 'La capacidad debe ser al menos 2';

  @override
  String get tripsStartDateLabel => 'Fecha de inicio';

  @override
  String get tripsEndDateLabel => 'Fecha de fin';

  @override
  String get tripsPickDate => 'Elige una fecha';

  @override
  String get tripsDatesRequired => 'Elige fechas de inicio y fin';

  @override
  String get tripsCreateSubmit => 'Crear viaje';

  @override
  String get tripsMembersTitle => 'Miembros';

  @override
  String get tripsPendingRequestsTitle => 'Solicitudes pendientes';

  @override
  String get tripsNoPendingRequests => 'No hay solicitudes pendientes';

  @override
  String get tripsJoinMessageLabel => 'Mensaje (opcional)';

  @override
  String get tripsRequestJoin => 'Solicitar unirse';

  @override
  String get tripsJoinNotOpen =>
      'Este viaje no está abierto a nuevos miembros.';

  @override
  String get tripsJoinFull => 'Este viaje está lleno.';

  @override
  String get tripsJoinRequestPendingTitle => 'Solicitud enviada';

  @override
  String get tripsJoinRequestPendingBody =>
      'Tu solicitud está esperando la respuesta del organizador.';

  @override
  String get tripsJoinRequestRejectedTitle => 'Solicitud rechazada';

  @override
  String get tripsJoinRequestRejectedBody =>
      'El organizador rechazó tu última solicitud. Puedes enviar una nueva.';

  @override
  String get tripsAccept => 'Aceptar';

  @override
  String get tripsReject => 'Rechazar';

  @override
  String get tripsInviteAction => 'Invitar personas';

  @override
  String get tripsInviteTitle => 'Invitar personas';

  @override
  String get tripsInviteSearchHint => 'Buscar por nombre o correo';

  @override
  String get tripsInviteSearchPrompt =>
      'Escribe al menos 2 caracteres para buscar.';

  @override
  String get tripsInviteNoResults => 'No hay usuarios que coincidan';

  @override
  String get tripsInviteSend => 'Invitar';

  @override
  String get tripsInvitePending => 'Invitado';

  @override
  String get tripsInvitedSectionTitle => 'Invitados';

  @override
  String get tripsNoPendingInvitations => 'No hay invitaciones pendientes';

  @override
  String get tripsInviteCancel => 'Cancelar invitación';

  @override
  String get tripsInvitationTitle => 'Estás invitado';

  @override
  String get tripsInvitationBody =>
      'El organizador te invitó a unirte a este viaje. Acepta para ser miembro.';

  @override
  String get tripsInvitationAccept => 'Aceptar y unirme';

  @override
  String get tripsInvitationDecline => 'Rechazar';

  @override
  String get tripsInviteFull =>
      'El viaje está lleno, no se puede invitar a más personas.';

  @override
  String get tripsStartTrip => 'Iniciar viaje';

  @override
  String get tripsStartNeedsMembers =>
      'Se necesitan al menos 2 miembros para iniciar el viaje.';

  @override
  String get tripsCancelTrip => 'Cancelar viaje';

  @override
  String get tripsActionSuccess => 'Listo';

  @override
  String get tripsExpensesAction => 'Gastos';

  @override
  String get tripsBalancesAction => 'Liquidaciones';

  @override
  String get expensesTitle => 'Gastos';

  @override
  String get expensesCreateTitle => 'Añadir gasto';

  @override
  String get expensesDetailTitle => 'Gasto';

  @override
  String get expensesEmpty => 'Aún no hay gastos.';

  @override
  String get expensesLedgerLocked =>
      'El libro está bloqueado tras la liquidación.';

  @override
  String get expensesTitleLabel => 'Título';

  @override
  String get expensesAmountBdtLabel => 'Importe (BDT)';

  @override
  String get expensesPaidByLabel => 'Pagado por';

  @override
  String get expensesParticipantsLabel => 'Participantes';

  @override
  String get expensesCreateSubmit => 'Guardar gasto';

  @override
  String get expensesFormIncomplete =>
      'Completa todos los campos obligatorios.';

  @override
  String get expensesSelectParticipants =>
      'Selecciona al menos un participante.';

  @override
  String get expensesTitleHint => 'p. ej. Desayuno, Hotel, Alquiler de coche';

  @override
  String get expensesSplitEquallyLabel => 'Dividir a partes iguales entre';

  @override
  String get expensesSelectAll => 'Seleccionar todos';

  @override
  String get expensesDeselectAll => 'Deseleccionar todos';

  @override
  String expensesShareAmount(String amount) {
    return 'Parte $amount';
  }

  @override
  String get expensesTitleRequired => 'Escribe un título para este gasto.';

  @override
  String get expensesAmountRequired => 'Escribe un importe mayor que 0.';

  @override
  String get expensesMinParticipants =>
      'Selecciona al menos 2 personas para dividir este gasto.';

  @override
  String get expensesNotEnoughMembers =>
      'Se necesitan al menos 2 miembros activos para añadir un gasto compartido.';

  @override
  String get expensesSharesTitle => 'Cuotas';

  @override
  String get expensesReceiptLabel => 'Recibo (opcional)';

  @override
  String get expensesReceiptHint =>
      'Adjunta una captura o foto de la factura para respaldar este gasto.';

  @override
  String get expensesReceiptAdd => 'Añadir foto';

  @override
  String get expensesReceiptChange => 'Cambiar foto';

  @override
  String get expensesReceiptRemove => 'Quitar';

  @override
  String get expensesReceiptCamera => 'Hacer foto';

  @override
  String get expensesReceiptGallery => 'Elegir de la galería';

  @override
  String get expensesReceiptSection => 'Recibo';

  @override
  String get expensesReceiptOpen => 'Ver recibo';

  @override
  String get settlementsTitle => 'Liquidaciones';

  @override
  String get settlementsBalancesTitle => 'Saldos';

  @override
  String get settlementsNoBalances => 'Aún no hay datos de saldo.';

  @override
  String get settlementsGenerate => 'Terminar viaje y liquidar';

  @override
  String get settlementsGenerated =>
      'Viaje terminado — liquidando transferencias';

  @override
  String get settlementsWaitingOrganizer =>
      'Esperando a que el organizador termine el viaje y liquide.';

  @override
  String get settlementsTransfersTitle => 'Transferencias sugeridas';

  @override
  String get settlementsMarkPaid => 'Marcar como pagado';

  @override
  String get settlementsConfirm => 'Confirmar recibido';

  @override
  String get settlementsProofLabel => 'Comprobante (opcional)';

  @override
  String get settlementsProofHint =>
      'Adjunta una captura o foto de la transferencia.';

  @override
  String get settlementsProofAdd => 'Añadir comprobante';

  @override
  String get settlementsProofChange => 'Cambiar comprobante';

  @override
  String get settlementsProofRemove => 'Quitar';

  @override
  String get settlementsProofView => 'Ver comprobante';

  @override
  String get settlementsMarkPaidTitle =>
      '¿Marcar esta transferencia como pagada?';

  @override
  String get settlementsMarkPaidConfirm => 'Marcar como pagado';

  @override
  String get tripsEndAndSettle => 'Terminar viaje y liquidar';

  @override
  String get tripsCompleteTrip => 'Completar viaje';

  @override
  String get tripsSettlingBanner =>
      'Liquidando — confirma las transferencias para finalizar.';

  @override
  String get tripsAllSettledBanner =>
      'Todas las transferencias confirmadas. El organizador puede completar el viaje.';

  @override
  String get tripsCompletedBanner => 'Este viaje está completado.';

  @override
  String get tripsSettlingReadOnlyExpenses =>
      'Los gastos están bloqueados durante la liquidación.';

  @override
  String get settlementsCompleteTrip => 'Completar viaje';

  @override
  String get settlementsCompleted => 'Viaje completado';

  @override
  String get settlementsAllConfirmed =>
      'Todas las transferencias están confirmadas.';

  @override
  String get profileMyTitle => 'Mi perfil';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileNameLabel => 'Nombre';

  @override
  String get profileEmailLabel => 'Correo';

  @override
  String get profileMemberSinceLabel => 'Miembro desde';

  @override
  String get profileEditName => 'Editar nombre';

  @override
  String get profileChangePhoto => 'Cambiar foto';

  @override
  String get profileSave => 'Guardar';

  @override
  String get profileCancel => 'Cancelar';

  @override
  String get profileNameUpdated => 'Nombre actualizado';

  @override
  String get profileAvatarUpdated => 'Foto de perfil actualizada';

  @override
  String get profileAvatarUploadFailed => 'No se pudo subir la foto de perfil';

  @override
  String get profileNameTooShort =>
      'El nombre debe tener al menos 2 caracteres';

  @override
  String get profileEmailReadOnlyHint =>
      'El correo es visible en los perfiles y no se puede cambiar aquí.';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get endTripDialogTitle => '¿Terminar este viaje?';

  @override
  String get endTripDialogMessage =>
      'Los gastos se bloquearán y SafarNama calculará quién paga a quién. Esto no se puede deshacer.';

  @override
  String get endTripDialogConfirm => 'Terminar viaje';

  @override
  String get cancelTripDialogTitle => '¿Cancelar este viaje?';

  @override
  String get cancelTripDialogMessage =>
      'El viaje se cerrará para todos y nadie podrá unirse. Esto no se puede deshacer.';

  @override
  String get cancelTripDialogConfirm => 'Sí, cancelar viaje';

  @override
  String get cancelTripDialogKeep => 'Mantener viaje';

  @override
  String get logoutDialogTitle => '¿Cerrar sesión?';

  @override
  String get logoutDialogMessage =>
      'Tendrás que iniciar sesión de nuevo para ver tus viajes y gastos.';

  @override
  String get logoutDialogConfirm => 'Sí, cerrar sesión';

  @override
  String get logoutDialogKeep => 'Seguir conectado';

  @override
  String get expensesTotalSpent => 'Total gastado';

  @override
  String expensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gastos',
      one: '1 gasto',
      zero: 'Sin gastos',
    );
    return '$_temp0';
  }

  @override
  String expensesPaidBy(String name) {
    return 'Pagado por $name';
  }

  @override
  String get expensesAllTitle => 'Todos los gastos';

  @override
  String get expensesEmptySubtitle =>
      'Agrega tu primer gasto para empezar a dividir costos.';

  @override
  String get settlementsTripTotal => 'Total del viaje';

  @override
  String settlementsYouOwe(String amount) {
    return 'Debes $amount';
  }

  @override
  String settlementsYouGetBack(String amount) {
    return 'Recibes $amount';
  }

  @override
  String get settlementsAllSquare => 'Estás al día';

  @override
  String get settlementsPaidLabel => 'Pagado';

  @override
  String get settlementsShareLabel => 'Parte';

  @override
  String get settlementsGetsBack => 'Recibe';

  @override
  String get settlementsOwes => 'Debe';

  @override
  String get settlementsSettled => 'Saldado';

  @override
  String get settlementsYouTag => 'Tú';

  @override
  String get settlementsStatusPending => 'Pendiente';

  @override
  String get settlementsStatusMarkedPaid => 'Marcado pagado';

  @override
  String get settlementsStatusConfirmed => 'Confirmado';

  @override
  String expensesSplitBetween(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dividido entre $count personas',
      one: 'Dividido con 1 persona',
    );
    return '$_temp0';
  }

  @override
  String get expensesPayerTag => 'Pagó';

  @override
  String get expensesDeleteTitle => '¿Eliminar este gasto?';

  @override
  String get expensesDeleteMessage =>
      'Se quitará del viaje y se recalcularán los saldos de todos.';

  @override
  String get expensesDeleteConfirm => 'Eliminar';

  @override
  String get tripsSearchHint => 'Buscar destino, título u origen';

  @override
  String get tripsMySearchHint => 'Buscar en tus viajes';

  @override
  String get tripsSearchClear => 'Borrar búsqueda';

  @override
  String get tripsDateRangeAny => 'Cualquier fecha';

  @override
  String get tripsDateRangeHelp => 'Selecciona las fechas del viaje';

  @override
  String get tripsDateRangeClear => 'Borrar fechas';

  @override
  String get tripsFiltersClearAll => 'Borrar filtros';

  @override
  String get tripsFilterNoResultsTitle => 'No se encontraron viajes';

  @override
  String get tripsFilterNoResultsBody =>
      'Prueba con otras palabras o un rango de fechas más amplio.';

  @override
  String get tripsMyFilterNoResultsBody =>
      'Ninguno de tus viajes coincide con esta búsqueda.';

  @override
  String tripsResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viajes encontrados',
      one: '1 viaje encontrado',
    );
    return '$_temp0';
  }

  @override
  String discoverGreeting(String name) {
    return 'Hola $name';
  }

  @override
  String get discoverGreetingFallback => 'Hola';

  @override
  String get discoverHeadline => '¿A dónde vamos?';

  @override
  String get discoverDatesThisWeekend => 'Este fin de semana';

  @override
  String get discoverDatesNextWeek => 'La próxima semana';

  @override
  String get discoverDatesThisMonth => 'Este mes';

  @override
  String get discoverDatesNextMonth => 'Próximo mes';

  @override
  String get discoverPickDates => 'Elegir fechas';

  @override
  String get discoverDepartingSoon => 'Salen pronto';

  @override
  String get myTripsEyebrow => 'Tus aventuras';

  @override
  String get bookmarksTitle => 'Viajes guardados';

  @override
  String get bookmarksEmptyTitle => 'Aún no hay viajes guardados';

  @override
  String get bookmarksEmptyBody =>
      'Toca el marcador de cualquier viaje para guardarlo aquí.';

  @override
  String bookmarksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viajes guardados',
      one: '1 viaje guardado',
      zero: 'Nada guardado',
    );
    return '$_temp0';
  }

  @override
  String get bookmarkAdd => 'Guardar viaje';

  @override
  String get bookmarkRemove => 'Quitar de guardados';

  @override
  String tripCardDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String tripCardSeatsLeft(int left, int capacity) {
    return '$left de $capacity plazas libres';
  }

  @override
  String get tripCardJoinRequestSent => 'Solicitud enviada';

  @override
  String get tripCardFull => 'Viaje completo';

  @override
  String get tripStatusOpen => 'Abierto';

  @override
  String get tripStatusStarted => 'En curso';

  @override
  String get tripStatusSettling => 'Liquidando';

  @override
  String get tripStatusCompleted => 'Completado';

  @override
  String get notificationsToday => 'Hoy';

  @override
  String get notificationsYesterday => 'Ayer';

  @override
  String get notificationsEarlier => 'Anteriores';

  @override
  String get profileAccountSection => 'Cuenta';

  @override
  String get profileEdit => 'Editar';

  @override
  String get profileEmailVisibleLabel => 'Correo · visible en tu perfil';

  @override
  String get profileLogOut => 'Cerrar sesión';

  @override
  String get createTripRoute => 'Ruta';

  @override
  String get createTripFrom => 'Desde';

  @override
  String get createTripTo => 'Hasta';

  @override
  String get createTripOriginHint => 'Origen, p. ej. Dhaka';

  @override
  String get createTripDestinationHint => 'Destino, p. ej. Sylhet';

  @override
  String get createTripSwap => 'Intercambiar origen y destino';

  @override
  String get createTripDates => 'Fechas';

  @override
  String get createTripStart => 'Inicio';

  @override
  String get createTripEnd => 'Fin';

  @override
  String get createTripSeats => 'Plazas';

  @override
  String get createTripSeatsHint => 'Contándote a ti';

  @override
  String get createTripSeatsLess => 'Menos plazas';

  @override
  String get createTripSeatsMore => 'Más plazas';

  @override
  String get createTripDetails => 'Detalles';

  @override
  String get createTripTitle => 'Título';

  @override
  String get createTripTitleHint =>
      'p. ej. Fin de semana en los jardines de té';

  @override
  String get createTripDescription => 'Descripción';

  @override
  String get createTripDescriptionHint => 'Plan, presupuesto, qué llevar…';

  @override
  String get createTripOriginRequired => 'Indica desde dónde sales';

  @override
  String get createTripTitleRequired => 'Ponle un título a tu viaje';

  @override
  String get createTripDescriptionRequired => 'Añade una breve descripción';

  @override
  String get tripStatusCancelled => 'Cancelado';

  @override
  String get tripStatMembers => 'Miembros';

  @override
  String tripStatSeatsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plazas libres',
      one: 'Plaza libre',
    );
    return '$_temp0';
  }

  @override
  String get tripStatDuration => 'Duración';

  @override
  String get tripAboutTitle => 'Sobre este viaje';

  @override
  String tripMembersOf(int count, int capacity) {
    return '$count de $capacity';
  }

  @override
  String get tripRoleOrganizer => 'Organizador';

  @override
  String get tripRoleMember => 'Miembro';

  @override
  String get tripHostTag => 'Anfitrión';

  @override
  String get tripJoinTitle => '¿Quieres unirte?';

  @override
  String get tripJoinHint => 'Saluda al organizador…';

  @override
  String get expensesAmountLabel => 'Importe';

  @override
  String get settlementsYouOweLabel => 'Debes';

  @override
  String get settlementsYouGetBackLabel => 'Te devuelven';

  @override
  String get tripShare => 'Compartir viaje';

  @override
  String get tripShareCopied => 'Detalles del viaje copiados';

  @override
  String get errorEmailNotVerified =>
      'Primero verifica tu correo. Te enviamos un código nuevo.';

  @override
  String get verifyEmailTitle => 'Verifica tu correo';

  @override
  String verifyEmailSubtitle(String email) {
    return 'Ingresa el código de 6 dígitos que enviamos a $email';
  }

  @override
  String get verifyEmailCodeLabel => 'Código de verificación';

  @override
  String get verifyEmailCodeHint => '123456';

  @override
  String get verifyEmailCodeInvalid => 'Ingresa el código de 6 dígitos';

  @override
  String get verifyEmailSubmit => 'Verificar';

  @override
  String get verifyEmailResend => '¿No lo recibiste? Reenviar código';

  @override
  String verifyEmailResendIn(int seconds) {
    return 'Reenviar código en ${seconds}s';
  }

  @override
  String get verifyEmailResent => 'Te enviamos un código nuevo';

  @override
  String get verifyEmailSuccess => 'Correo verificado. ¡Bienvenido!';

  @override
  String get verifyEmailWrongEmail => '¿Correo incorrecto?';

  @override
  String get loginForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get forgotPasswordTitle => '¿Olvidaste tu contraseña?';

  @override
  String get forgotPasswordSubtitle =>
      'Ingresa el correo de tu cuenta y te enviaremos un código para restablecerla';

  @override
  String get forgotPasswordSubmit => 'Enviar código';

  @override
  String get forgotPasswordRemembered => '¿La recordaste?';

  @override
  String get resetCodeTitle => 'Ingresa el código';

  @override
  String get resetPasswordTitle => 'Crea una nueva contraseña';

  @override
  String get resetPasswordSubtitle =>
      'Elige una contraseña que no hayas usado aquí antes';

  @override
  String get resetPasswordNewLabel => 'Nueva contraseña';

  @override
  String get resetPasswordConfirmLabel => 'Confirmar contraseña';

  @override
  String get resetPasswordConfirmHint =>
      'Vuelve a ingresar la nueva contraseña';

  @override
  String get resetPasswordMismatch => 'Las contraseñas no coinciden';

  @override
  String get resetPasswordSubmit => 'Restablecer contraseña';

  @override
  String get resetPasswordSuccess =>
      'Contraseña actualizada. Inicia sesión con tu nueva contraseña.';

  @override
  String get authEmailInvalid => 'Ingresa un correo electrónico válido';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String onboardingNextStep(int step, int total) {
    return 'Siguiente, paso $step de $total';
  }

  @override
  String get onboardingDiscoverTitle => 'Encuentra viajes que valen';

  @override
  String get onboardingDiscoverTitleAccent => 'la pena';

  @override
  String get onboardingDiscoverBody =>
      'Explora viajes en grupo a las montañas, los jardines de té y las playas, y reserva tu lugar con un toque.';

  @override
  String get onboardingPlanTitle => 'Planéalo';

  @override
  String get onboardingPlanTitleAccent => 'juntos';

  @override
  String get onboardingPlanBody =>
      'Crea un viaje, elige las fechas y los lugares, y deja que tus amigos se unan. Todos ven el mismo plan.';

  @override
  String get onboardingSplitTitle => 'Divide gastos,';

  @override
  String get onboardingSplitTitleAccent => 'conserva amigos';

  @override
  String onboardingSplitBody(String appName) {
    return 'Añade gastos sobre la marcha. $appName calcula quién le debe a quién, así saldar cuentas toma segundos.';
  }

  @override
  String get onboardingWelcomeTitle => 'Viajen juntos,';

  @override
  String get onboardingWelcomeTitleAccent => 'de la forma fácil';

  @override
  String get onboardingWelcomeBody =>
      'Planifica viajes, comparte gastos y salda cuentas con tu grupo, todo en un solo lugar.';

  @override
  String get onboardingCreateAccount => 'Crear cuenta';

  @override
  String get onboardingHaveAccount => 'Ya tengo una cuenta';

  @override
  String get homeGoodMorning => 'Buenos días';

  @override
  String get homeGoodAfternoon => 'Buenas tardes';

  @override
  String get homeGoodEvening => 'Buenas noches';

  @override
  String get homeTitleFallback => 'Bienvenido de nuevo';

  @override
  String get discoverEyebrow => 'Explora viajes en grupo';

  @override
  String get weatherClear => 'Despejado';

  @override
  String get weatherPartlyCloudy => 'Parcialmente nublado';

  @override
  String get weatherCloudy => 'Nublado';

  @override
  String get weatherFog => 'Niebla';

  @override
  String get weatherDrizzle => 'Llovizna';

  @override
  String get weatherRain => 'Lluvia';

  @override
  String get weatherSnow => 'Nieve';

  @override
  String get weatherThunderstorm => 'Tormenta';

  @override
  String get weatherFeelsLike => 'Sensación';

  @override
  String get weatherHumidity => 'Humedad';

  @override
  String get weatherWind => 'Viento';

  @override
  String weatherWindValue(int speed) {
    return '$speed km/h';
  }

  @override
  String weatherHighLow(String high, String low) {
    return 'Máx $high Mín $low';
  }

  @override
  String weatherSummary(
    String place,
    String temperature,
    String condition,
    String high,
    String low,
  ) {
    return 'Clima en $place: $temperature, $condition. Máxima $high, mínima $low.';
  }

  @override
  String get weatherYourArea => 'Tu zona';

  @override
  String get weatherLoading => 'Cargando el clima';

  @override
  String get weatherUnavailable => 'Clima no disponible';

  @override
  String get weatherUnavailableBody =>
      'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get homeTab => 'Inicio';

  @override
  String get homeSeeAll => 'Ver todos los viajes';

  @override
  String get homeUpcomingTripsTitle => 'Próximos viajes';

  @override
  String get homeSeeAllMyTrips => 'Ver todos mis viajes';

  @override
  String get homeNoOpenTripsTitle => 'No hay viajes abiertos';

  @override
  String get homeNoOpenTripsBody =>
      'Aquí aparecen los viajes abiertos que organizas. Los viajes a los que te uniste y los anteriores están en Mis viajes.';

  @override
  String myTripsAllCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viajes',
      one: '1 viaje',
    );
    return '$_temp0';
  }

  @override
  String get weatherNow => 'Ahora';

  @override
  String get weatherTipStorm =>
      'Hay tormentas hoy. Mejor quedarse adentro y mantener los planes flexibles.';

  @override
  String weatherTipRain(String low) {
    return 'Lloverá hoy. Ten un paraguas a mano, baja a $low esta noche.';
  }

  @override
  String weatherTipSnow(String low) {
    return 'Nieve y frío. Abrígate bien, baja a $low esta noche.';
  }

  @override
  String weatherTipFog(String low) {
    return 'Hay niebla, conduce con calma. Baja a $low esta noche.';
  }

  @override
  String get weatherTipHot =>
      'Hace calor hoy. Bebe mucha agua y busca sombra al mediodía.';

  @override
  String weatherTipCold(String low) {
    return 'Hace frío. Lleva una capa abrigada, baja a $low esta noche.';
  }

  @override
  String weatherTipClearDay(String low) {
    return 'Cielo despejado, un gran día para salir. Baja a $low esta noche.';
  }

  @override
  String weatherTipClearNight(String low) {
    return 'Una noche clara y tranquila. Baja a $low por la mañana.';
  }

  @override
  String weatherTipCloudy(String low) {
    return 'Nublado casi todo el día, pero templado. Bueno para caminar, lleva una capa ligera, baja a $low esta noche.';
  }

  @override
  String tripsInvitationFrom(String name) {
    return '$name te invitó';
  }

  @override
  String tripsInvitationSeats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count plazas',
      one: 'Queda 1 plaza',
      zero: 'Sin plazas libres',
    );
    return '$_temp0';
  }

  @override
  String get tripsInvitationFullNote =>
      'El viaje está lleno ahora mismo, así que no puedes aceptar la invitación.';

  @override
  String get tripsInvitationClosedNote =>
      'Este viaje ya no acepta nuevos miembros.';

  @override
  String get tripsInvitationDeclineTitle => '¿Rechazar esta invitación?';

  @override
  String get tripsInvitationDeclineBody =>
      'El organizador verá que la rechazaste. Mientras el viaje esté abierto, podrás pedir unirte más tarde.';

  @override
  String get tripsInvitationAcceptedToast =>
      '¡Ya estás dentro! Bienvenido al viaje.';

  @override
  String get tripsInvitationDeclinedToast => 'Invitación rechazada';

  @override
  String get tripsInvitedSectionSubtitle => 'Esperando respuesta';

  @override
  String get tripsInvitedEmptyTitle => 'Aún no has invitado a nadie';

  @override
  String get tripsInvitedEmptyBody =>
      'Invita a tus amigos por nombre o correo para llenar las plazas libres.';

  @override
  String get tripsInviteWithdraw => 'Retirar';

  @override
  String get tripsInviteWithdrawTitle => '¿Retirar la invitación?';

  @override
  String tripsInviteWithdrawBody(String name) {
    return '$name ya no podrá aceptarla. Puedes volver a invitarle más tarde.';
  }

  @override
  String get tripsInviteWithdrawnToast => 'Invitación retirada';

  @override
  String tripsInviteSentToast(String name) {
    return 'Invitación enviada a $name';
  }

  @override
  String get tripsInviteSearchPromptTitle => 'Busca a quién invitar';

  @override
  String get tripsInviteNoResultsBody =>
      'Prueba con otra ortografía o busca por correo.';

  @override
  String get tripsInviteSentJustNow => 'Invitado ahora mismo';

  @override
  String tripsInviteSentMinutes(int count) {
    return 'Invitado hace $count min';
  }

  @override
  String tripsInviteSentHours(int count) {
    return 'Invitado hace $count h';
  }

  @override
  String tripsInviteSentDays(int count) {
    return 'Invitado hace $count d';
  }

  @override
  String tripsInviteSentOn(String date) {
    return 'Invitado el $date';
  }

  @override
  String get commonClose => 'Cerrar';
}
