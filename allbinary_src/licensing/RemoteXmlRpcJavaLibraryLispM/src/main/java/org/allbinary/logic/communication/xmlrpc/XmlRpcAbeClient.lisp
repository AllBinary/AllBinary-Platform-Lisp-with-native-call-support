;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.communication.xmlrpc

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass XmlRpcAbeClient (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_remoteMethod :initform nil)
   (f_clientInfo :initform nil)
   (f_client :initform nil)
   (f_server :initform 0)
   (f_start :initform 0)
   (f_maxServers :initform 0)
   (f_isDone :initform nil)
   (f_START_SERVER :initform nil)
   (f_TRYING :initform nil)
   (f_SEP :initform nil)
   (f_CLIENT_INFO :initform nil)
   (f_RESULT :initform nil)
   (f_INVALID :initform nil)
   (f_EXCEPTION_IN_CLIENT :initform nil)
   (f_SERVER_REPORTED_ERROR :initform nil)
   (f_UNKNOWN_ERROR :initform nil)
   (f_TRYING_OTHER_SERVERS :initform nil)
   (f_HOST_NOT_RESOLVED_MSG :initform nil)
   (f_HOST_NOT_RESOLVED :initform nil)
   (f_myRandomFactory :initform nil)))

(defvar XmlRpcAbeClient.jcell_isOnline :jnone)
(defun XmlRpcAbeClient.jstatic_isOnline ()
  (when (eq XmlRpcAbeClient.jcell_isOnline :jnone) (setf XmlRpcAbeClient.jcell_isOnline t))
  XmlRpcAbeClient.jcell_isOnline)
(defun (setf XmlRpcAbeClient.jstatic_isOnline) (value) (setf XmlRpcAbeClient.jcell_isOnline value))

    
(defun XmlRpcAbeClient.jnew_2 (_clientInfo _remoteMethod)
  (declare (ignorable _clientInfo _remoteMethod))
  (let ((this (make-instance 'XmlRpcAbeClient)))
    (XmlRpcAbeClient.jinit_2 this _clientInfo _remoteMethod)
    this))

(defun XmlRpcAbeClient.jinit_2 (this _clientInfo _remoteMethod)
  (declare (ignorable this _clientInfo _remoteMethod))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_client) (NullXmlRpcHandler.jstatic_NULL_XML_RPC_HANDLER))
    
    
    
    
    (setf (slot-value this 'f_START_SERVER) "Start With Server #")
    (setf (slot-value this 'f_TRYING) "Trying Server #")
    (setf (slot-value this 'f_SEP) (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))
    (setf (slot-value this 'f_CLIENT_INFO) (JR.unescape "Client Info: \\n"))
    (setf (slot-value this 'f_RESULT) (JR.i32 (+ (slot-value (CommonLabels.jm_getInstance_0) 'f_RESULT_) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))))
    (setf (slot-value this 'f_INVALID) "License data is Invalid Trying Other Servers")
    (setf (slot-value this 'f_EXCEPTION_IN_CLIENT) "Exception in client")
    (setf (slot-value this 'f_SERVER_REPORTED_ERROR) "Server reported error")
    (setf (slot-value this 'f_UNKNOWN_ERROR) "Unknown License Retrieval Failure")
    (setf (slot-value this 'f_TRYING_OTHER_SERVERS) "IOException Trying Other Servers")
    (setf (slot-value this 'f_HOST_NOT_RESOLVED_MSG) "Not Trying Again Since Host Unresolved")
    (setf (slot-value this 'f_HOST_NOT_RESOLVED) "Host is unresolved")
    (setf (slot-value this 'f_myRandomFactory) (MyRandomFactory.jm_getInstance_0))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf (slot-value this 'f_remoteMethod) _remoteMethod)
        (setf (slot-value this 'f_clientInfo) _clientInfo)
        (if (> (jm_getNumberOfLicenseServers_0 _clientInfo) 1)
            (progn
            (setf (slot-value this 'f_maxServers) (JR.i32 (- (jm_getNumberOfLicenseServers_0 _clientInfo) 2)))
            (setf (slot-value this 'f_start) (JR.i32 (+ (jm_getAbsoluteNextInt_1 (slot-value this 'f_myRandomFactory) (slot-value this 'f_maxServers)) 1))))
            (if (eq (jm_getNumberOfLicenseServers_0 _clientInfo) 1)
            (progn
            (setf (slot-value this 'f_maxServers) 0)
            (setf (slot-value this 'f_start) 0))))
        (setf (slot-value this 'f_isDone) nil)
        (setf (slot-value this 'f_server) (slot-value this 'f_start))
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (slot-value this 'f_START_SERVER))
        (jm_appendint_1 _stringBuffer (jm_getServer_0 this))
        (jm_append_1 _stringBuffer (slot-value this 'f_SEP))
        (jm_append_1 _stringBuffer (jm_getLicenseServer_1 _clientInfo (jm_getServer_0 this)))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_get_1) (defgeneric jm_get_1 (this p1)))
(defmethod jm_get_1 ((this XmlRpcAbeClient) _anyType)
  (declare (ignorable this _anyType))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (slot-value this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this)
        (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(unless (fboundp 'jm_tryAnother_1) (defgeneric jm_tryAnother_1 (this p1)))
(defmethod jm_tryAnother_1 ((this XmlRpcAbeClient) _anyType)
  (declare (ignorable this _anyType))
  (let ()
    (block jreturn
        (if (< (jm_getServer_0 this) (jm_getMaxServers_0 this))
            (progn
            (jm_setServer_1 this (JR.i32 (+ (jm_getServer_0 this) 1))))
            (progn
            (jm_setServer_1 this 0)))
        (if (and (/= (jm_getServer_0 this) (jm_getStart_0 this)) (not (jm_isIsDone_0 this)))
            (progn
            (return-from jreturn (jm_get_1 this _anyType)))
            (progn
            (jm_setIsDone_1 this t)))
        (JR.throw (JR.newException "Exception" "Tried All Servers But Still Failed")))))

    
(unless (fboundp 'jm_getClientInfo_0) (defgeneric jm_getClientInfo_0 (this)))
(defmethod jm_getClientInfo_0 ((this XmlRpcAbeClient))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_clientInfo)))))

    
(unless (fboundp 'jm_getClient_0) (defgeneric jm_getClient_0 (this)))
(defmethod jm_getClient_0 ((this XmlRpcAbeClient))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_client)))))

    
(unless (fboundp 'jm_setClient_1) (defgeneric jm_setClient_1 (this p1)))
(defmethod jm_setClient_1 ((this XmlRpcAbeClient) _client)
  (declare (ignorable this _client))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_client) _client))))

    
(unless (fboundp 'jm_getServer_0) (defgeneric jm_getServer_0 (this)))
(defmethod jm_getServer_0 ((this XmlRpcAbeClient))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_server)))))

    
(unless (fboundp 'jm_setServer_1) (defgeneric jm_setServer_1 (this p1)))
(defmethod jm_setServer_1 ((this XmlRpcAbeClient) _server)
  (declare (ignorable this _server))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_server) _server))))

    
(unless (fboundp 'jm_getStart_0) (defgeneric jm_getStart_0 (this)))
(defmethod jm_getStart_0 ((this XmlRpcAbeClient))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_start)))))

    
(unless (fboundp 'jm_setStart_1) (defgeneric jm_setStart_1 (this p1)))
(defmethod jm_setStart_1 ((this XmlRpcAbeClient) _start)
  (declare (ignorable this _start))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_start) _start))))

    
(unless (fboundp 'jm_getMaxServers_0) (defgeneric jm_getMaxServers_0 (this)))
(defmethod jm_getMaxServers_0 ((this XmlRpcAbeClient))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_maxServers)))))

    
(unless (fboundp 'jm_setMaxServers_1) (defgeneric jm_setMaxServers_1 (this p1)))
(defmethod jm_setMaxServers_1 ((this XmlRpcAbeClient) _maxServers)
  (declare (ignorable this _maxServers))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_maxServers) _maxServers))))

    
(unless (fboundp 'jm_isIsDone_0) (defgeneric jm_isIsDone_0 (this)))
(defmethod jm_isIsDone_0 ((this XmlRpcAbeClient))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_isDone)))))

    
(unless (fboundp 'jm_setIsDone_1) (defgeneric jm_setIsDone_1 (this p1)))
(defmethod jm_setIsDone_1 ((this XmlRpcAbeClient) _isDone)
  (declare (ignorable this _isDone))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_isDone) _isDone))))

    
(unless (fboundp 'jm_getRemoteMethod_0) (defgeneric jm_getRemoteMethod_0 (this)))
(defmethod jm_getRemoteMethod_0 ((this XmlRpcAbeClient))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_remoteMethod)))))


(JR.classPackage "XmlRpcAbeClient" "org.allbinary.logic.communication.xmlrpc")

