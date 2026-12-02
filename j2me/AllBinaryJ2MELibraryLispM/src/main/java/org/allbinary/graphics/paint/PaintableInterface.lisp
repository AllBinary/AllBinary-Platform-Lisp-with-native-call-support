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
;;;; package org.allbinary.graphics.paint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PaintableInterface (JObject)
  ())

(defun PaintableInterface.jnew_0 ()
  (let ((this (make-instance 'PaintableInterface)))
    (PaintableInterface.jinit_0 this)
    this))

(defun PaintableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this PaintableInterface) _graphics)
  (declare (ignorable this _graphics))
  (error (JR.newException "AbstractMethodError" "paint")))

    
(unless (fboundp 'jm_paintThreed_1) (defgeneric jm_paintThreed_1 (this p1)))
(defmethod jm_paintThreed_1 ((this PaintableInterface) _graphics)
  (declare (ignorable this _graphics))
  (error (JR.newException "AbstractMethodError" "paintThreed")))


(JR.classPackage "PaintableInterface" "org.allbinary.graphics.paint")

