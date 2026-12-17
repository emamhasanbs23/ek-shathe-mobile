// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Ek-Shathe';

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
      'Hay una nueva versión de Ek-Shathe. Actualiza para continuar.';

  @override
  String get splashUpdateAvailableTitle => 'Actualización disponible';

  @override
  String get splashUpdateAvailableMessage =>
      'Hay una nueva versión de Ek-Shathe. Actualiza ahora.';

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
  String get registerNameLabel => 'Nombre';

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
  String get registerSuccess => 'Cuenta creada. Inicia sesión.';

  @override
  String get tripsDiscoverTab => 'Explorar';

  @override
  String get tripsMyTripsTab => 'Mis viajes';

  @override
  String get notificationsTab => 'Avisos';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get notificationsEmpty => 'Aún no hay notificaciones.';

  @override
  String get notificationsMarkAllRead => 'Marcar todo leído';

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
  String get tripsAccept => 'Aceptar';

  @override
  String get tripsReject => 'Rechazar';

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
  String get tripsBalancesAction => 'Saldos y liquidación';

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
  String get expensesTypeLabel => 'Tipo';

  @override
  String get expensesTypeShared => 'Compartido';

  @override
  String get expensesTypePersonal => 'Personal';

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
  String get expensesSharesTitle => 'Cuotas';

  @override
  String get expensesAdjustmentsTitle => 'Ajustes';

  @override
  String get expensesNoAdjustments => 'Aún no hay ajustes.';

  @override
  String get expensesAdjustmentAmountLabel => 'Importe del ajuste (BDT)';

  @override
  String get expensesAdjustmentReasonLabel => 'Motivo';

  @override
  String get expensesAddAdjustment => 'Añadir ajuste';

  @override
  String get settlementsTitle => 'Saldos y liquidación';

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
}
