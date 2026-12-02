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
;;;; package org.allbinary.game.layer.hud

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LapInfo (JObject)
  ((f_numberOfLaps :initform 0)
   (f_totalLaps :initform 0)))

(defvar LapInfo.jcell_NULL_LAP_INFO :jnone)
(defun LapInfo.jstatic_NULL_LAP_INFO ()
  (when (eq LapInfo.jcell_NULL_LAP_INFO :jnone) (setf LapInfo.jcell_NULL_LAP_INFO (LapInfo.jnew_1 (JR.i32 (- 1)))))
  LapInfo.jcell_NULL_LAP_INFO)
(defun (setf LapInfo.jstatic_NULL_LAP_INFO) (value) (setf LapInfo.jcell_NULL_LAP_INFO value))

    
(defun LapInfo.jnew_1 (_totalLaps)
  (declare (ignorable _totalLaps))
  (let ((this (make-instance 'LapInfo)))
    (LapInfo.jinit_1 this _totalLaps)
    this))

(defun LapInfo.jinit_1 (this _totalLaps)
  (declare (ignorable this _totalLaps))
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_totalLaps) _totalLaps)
        (setf (slot-value this 'f_numberOfLaps) 1)))
  this)

    
(unless (fboundp 'jm_add_0) (defgeneric jm_add_0 (this)))
(defmethod jm_add_0 ((this LapInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_numberOfLaps) (JR.i32 (+ (slot-value this 'f_numberOfLaps) 1))))))

    
(unless (fboundp 'jm_getCurrentLap_0) (defgeneric jm_getCurrentLap_0 (this)))
(defmethod jm_getCurrentLap_0 ((this LapInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_numberOfLaps)))))

    
(unless (fboundp 'jm_getTotalLaps_0) (defgeneric jm_getTotalLaps_0 (this)))
(defmethod jm_getTotalLaps_0 ((this LapInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_totalLaps)))))

    
(unless (fboundp 'jm_isDone_0) (defgeneric jm_isDone_0 (this)))
(defmethod jm_isDone_0 ((this LapInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (>= (slot-value this 'f_numberOfLaps) (slot-value this 'f_totalLaps))
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this LapInfo))
  (declare (ignorable this))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "isDone: ")
        (jm_appendboolean_1 _stringBuffer (jm_isDone_0 this))
        (jm_append_1 _stringBuffer " CurrentLap: ")
        (jm_appendint_1 _stringBuffer (jm_getCurrentLap_0 this))
        (jm_append_1 _stringBuffer " Total Laps: ")
        (jm_appendint_1 _stringBuffer (jm_getTotalLaps_0 this))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))


(JR.classPackage "LapInfo" "org.allbinary.game.layer.hud")

