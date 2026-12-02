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

(defclass LocationPaintableInterface (JObject)
  ())

(defun LocationPaintableInterface.jnew_0 ()
  (let ((this (make-instance 'LocationPaintableInterface)))
    (LocationPaintableInterface.jinit_0 this)
    this))

(defun LocationPaintableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this LocationPaintableInterface) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (error (JR.newException "AbstractMethodError" "paintXY")))


(JR.classPackage "LocationPaintableInterface" "org.allbinary.graphics.paint")

