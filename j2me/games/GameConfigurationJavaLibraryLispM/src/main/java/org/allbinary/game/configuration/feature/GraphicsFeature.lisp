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
;;;; package org.allbinary.game.configuration.feature

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GraphicsFeature (Feature)
  ())

    
(defun GraphicsFeature.jnew_1 (_name)
  (declare (ignorable _name))
  (let ((this (make-instance 'GraphicsFeature)))
    (GraphicsFeature.jinit_1 this _name)
    this))

(defun GraphicsFeature.jinit_1 (this _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (progn (JR.superInit "Feature" 1 this _name) nil)))
  this)
(JR.inheritStatics "GraphicsFeature" "Feature")


(JR.classPackage "GraphicsFeature" "org.allbinary.game.configuration.feature")

