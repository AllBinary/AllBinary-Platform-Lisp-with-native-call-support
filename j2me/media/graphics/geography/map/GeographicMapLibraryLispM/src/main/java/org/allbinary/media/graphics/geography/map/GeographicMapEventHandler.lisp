;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.graphics.geography.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapEventHandler (BasicEventHandler)
  ((f_list :initform nil)))

(defvar GeographicMapEventHandler.jcell_instance :jnone)
(defun GeographicMapEventHandler.jstatic_instance ()
  (when (eq GeographicMapEventHandler.jcell_instance :jnone) (setf GeographicMapEventHandler.jcell_instance (GeographicMapEventHandler.jnew_0)))
  GeographicMapEventHandler.jcell_instance)
(defun (setf GeographicMapEventHandler.jstatic_instance) (value) (setf GeographicMapEventHandler.jcell_instance value))

    
(defun GeographicMapEventHandler.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GeographicMapEventHandler.jstatic_instance)))))

    
(defun GeographicMapEventHandler.jnew_0 ()
  (let ((this (make-instance 'GeographicMapEventHandler)))
    (GeographicMapEventHandler.jinit_0 this)
    this))

(defun GeographicMapEventHandler.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (defgeneric jm_addListener_1 (this p1)))
(defmethod jm_addListener_1 ((this GeographicMapEventHandler) _gameLayer)
  (declare (ignorable this _gameLayer))
  (let ()
    (block jreturn
        (if (not (jm_contains_1 (slot-value this 'f_list) _gameLayer))
            (progn
            (jm_add_1 (slot-value this 'f_list) _gameLayer))))))

    
(unless (fboundp 'jm_removeAllListeners_0) (defgeneric jm_removeAllListeners_0 (this)))
(defmethod jm_removeAllListeners_0 ((this GeographicMapEventHandler))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (slot-value this 'f_list))
        (call-next-method this))))

    
(unless (fboundp 'jm_removeListener_1) (defgeneric jm_removeListener_1 (this p1)))
(defmethod jm_removeListener_1 ((this GeographicMapEventHandler) _eventListenerInterface)
  (declare (ignorable this _eventListenerInterface))
  (let ()
    (block jreturn
        (jm_remove_1 (slot-value this 'f_list) _eventListenerInterface)
        (call-next-method this _eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_0) (defgeneric jm_fireEvent_0 (this)))
(defmethod jm_fireEvent_0 ((this GeographicMapEventHandler))
  (declare (ignorable this))
  (let (_gameLayer _index)
  (declare (ignorable _gameLayer _index))
    (block jreturn
        (progn
            (setf _index (jm_size_0 (slot-value this 'f_list)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (handler-case (progn
                (setf _gameLayer (jm_get_1 (slot-value this 'f_list) _index))
                (jm_move_0 _gameLayer))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) _e)))))))))))
(JR.inheritStatics "GeographicMapEventHandler" "BasicEventHandler")


(JR.classPackage "GeographicMapEventHandler" "org.allbinary.media.graphics.geography.map")

