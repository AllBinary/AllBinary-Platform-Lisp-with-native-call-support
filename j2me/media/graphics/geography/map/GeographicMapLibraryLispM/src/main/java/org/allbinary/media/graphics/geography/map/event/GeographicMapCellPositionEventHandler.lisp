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
;;;; package org.allbinary.media.graphics.geography.map.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapCellPositionEventHandler (BasicEventHandler)
  ((f_list :initform nil)))

(defvar GeographicMapCellPositionEventHandler.jcell_instance :jnone)
(defun GeographicMapCellPositionEventHandler.jstatic_instance ()
  (when (eq GeographicMapCellPositionEventHandler.jcell_instance :jnone) (setf GeographicMapCellPositionEventHandler.jcell_instance (GeographicMapCellPositionEventHandler.jnew_0)))
  GeographicMapCellPositionEventHandler.jcell_instance)
(defun (setf GeographicMapCellPositionEventHandler.jstatic_instance) (value) (setf GeographicMapCellPositionEventHandler.jcell_instance value))

    
(defun GeographicMapCellPositionEventHandler.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GeographicMapCellPositionEventHandler.jstatic_instance)))))

    
(defun GeographicMapCellPositionEventHandler.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionEventHandler)))
    (GeographicMapCellPositionEventHandler.jinit_0 this)
    this))

(defun GeographicMapCellPositionEventHandler.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (defgeneric jm_addListener_1 (this p1)))
(defmethod jm_addListener_1 ((this GeographicMapCellPositionEventHandler) _miniMapLayer)
  (declare (ignorable this _miniMapLayer))
  (let ()
    (block jreturn
        (if (not (jm_contains_1 (slot-value this 'f_list) _miniMapLayer))
            (progn
            (jm_add_1 (slot-value this 'f_list) _miniMapLayer))))))

    
(unless (fboundp 'jm_removeAllListeners_0) (defgeneric jm_removeAllListeners_0 (this)))
(defmethod jm_removeAllListeners_0 ((this GeographicMapCellPositionEventHandler))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (slot-value this 'f_list))
        (call-next-method this))))

    
(unless (fboundp 'jm_removeListener_1) (defgeneric jm_removeListener_1 (this p1)))
(defmethod jm_removeListener_1 ((this GeographicMapCellPositionEventHandler) _eventListenerInterface)
  (declare (ignorable this _eventListenerInterface))
  (let ()
    (block jreturn
        (jm_remove_1 (slot-value this 'f_list) _eventListenerInterface)
        (call-next-method this _eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_1) (defgeneric jm_fireEvent_1 (this p1)))
(defmethod jm_fireEvent_1 ((this GeographicMapCellPositionEventHandler) _eventObject)
  (declare (ignorable this _eventObject))
  (let (_miniMapLayer _index)
  (declare (ignorable _miniMapLayer _index))
    (block jreturn
        (progn
            (setf _index (jm_size_0 (slot-value this 'f_list)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (handler-case (progn
                (setf _miniMapLayer (jm_get_1 (slot-value this 'f_list) _index))
                (jm_onGeographicMapCellPositionEvent_1 _miniMapLayer _eventObject))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) _e))))))))
        (call-next-method this _eventObject))))

    
(unless (fboundp 'jm_fireRemoveEvent_1) (defgeneric jm_fireRemoveEvent_1 (this p1)))
(defmethod jm_fireRemoveEvent_1 ((this GeographicMapCellPositionEventHandler) _eventObject)
  (declare (ignorable this _eventObject))
  (let (_list _miniMapLayer _index _eventListenerInterface _geographicMapCellPositionEventListenerInterface _size)
  (declare (ignorable _list _miniMapLayer _index _eventListenerInterface _geographicMapCellPositionEventListenerInterface _size))
    (block jreturn
        (setf _list (slot-value this 'f_eventListenerInterfaceList))
        (progn
            (setf _index (jm_size_0 (slot-value this 'f_list)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (handler-case (progn
                (setf _miniMapLayer (jm_get_1 (slot-value this 'f_list) _index))
                (jm_onRemoveGeographicMapCellPositionEvent_1 _miniMapLayer _eventObject))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) _e))))))))
        (setf _eventListenerInterface nil)
        (setf _geographicMapCellPositionEventListenerInterface nil)
        (setf _size (jm_size_0 _list))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (handler-case (progn
                (setf _eventListenerInterface (jm_get_1 _list _index))
                (setf _geographicMapCellPositionEventListenerInterface _eventListenerInterface)
                (jm_onRemoveGeographicMapCellPositionEvent_1 _geographicMapCellPositionEventListenerInterface _eventObject))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) _e)))))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this GeographicMapCellPositionEventHandler) _eventObject _eventListenerInterface)
  (declare (ignorable this _eventObject _eventListenerInterface))
  (let (_geographicMapCellPositionEventListenerInterface)
  (declare (ignorable _geographicMapCellPositionEventListenerInterface))
    (block jreturn
        (setf _geographicMapCellPositionEventListenerInterface _eventListenerInterface)
        (jm_onGeographicMapCellPositionEvent_1 _geographicMapCellPositionEventListenerInterface _eventObject))))
(JR.inheritStatics "GeographicMapCellPositionEventHandler" "BasicEventHandler")


(JR.classPackage "GeographicMapCellPositionEventHandler" "org.allbinary.media.graphics.geography.map.event")

