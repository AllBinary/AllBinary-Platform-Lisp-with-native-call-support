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
;;;; package org.allbinary.game.displayable.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PreGameLockableFormPaintableFactory (ItemPaintableFactory)
  ((f_lockedIndex :initform 0)))

    
(defun PreGameLockableFormPaintableFactory.jnew_1 (_lockedIndex)
  (declare (ignorable _lockedIndex))
  (let ((this (make-instance 'PreGameLockableFormPaintableFactory)))
    (PreGameLockableFormPaintableFactory.jinit_1 this _lockedIndex)
    this))

(defun PreGameLockableFormPaintableFactory.jinit_1 (this _lockedIndex)
  (declare (ignorable this _lockedIndex))
  (JR.superInit "ItemPaintableFactory" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_lockedIndex) _lockedIndex)))
  this)

    
(unless (fboundp 'jm_getInstanceItemPaintable_1) (defgeneric jm_getInstanceItemPaintable_1 (this p1)))
(defmethod jm_getInstanceItemPaintable_1 ((this PreGameLockableFormPaintableFactory) _paintableForm)
  (declare (ignorable this _paintableForm))
  (let ()
    (block jreturn
        (return-from jreturn (PreGameLockablePaintable.jnew_2 _paintableForm (slot-value this 'f_lockedIndex))))))
(JR.inheritStatics "PreGameLockableFormPaintableFactory" "ItemPaintableFactory")


(JR.classPackage "PreGameLockableFormPaintableFactory" "org.allbinary.game.displayable.canvas")

