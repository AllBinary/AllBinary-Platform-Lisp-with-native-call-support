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
;;;; package org.allbinary.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass FullScreenInterface (JObject)
  ())

(defun FullScreenInterface.jnew_0 ()
  (let ((this (make-instance 'FullScreenInterface)))
    (FullScreenInterface.jinit_0 this)
    this))

(defun FullScreenInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isFullScreenMode_0) (defgeneric jm_isFullScreenMode_0 (this)))
(defmethod jm_isFullScreenMode_0 ((this FullScreenInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "isFullScreenMode")))

    
(unless (fboundp 'jm_setFullScreenMode_1) (defgeneric jm_setFullScreenMode_1 (this p1)))
(defmethod jm_setFullScreenMode_1 ((this FullScreenInterface) _mode)
  (declare (ignorable this _mode))
  (error (JR.newException "AbstractMethodError" "setFullScreenMode")))

    
(unless (fboundp 'jm_stopWaiting_0) (defgeneric jm_stopWaiting_0 (this)))
(defmethod jm_stopWaiting_0 ((this FullScreenInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "stopWaiting")))

    
(unless (fboundp 'jm_waitOnNotify_1) (defgeneric jm_waitOnNotify_1 (this p1)))
(defmethod jm_waitOnNotify_1 ((this FullScreenInterface) _wait)
  (declare (ignorable this _wait))
  (error (JR.newException "AbstractMethodError" "waitOnNotify")))


(JR.classPackage "FullScreenInterface" "org.allbinary.canvas")

