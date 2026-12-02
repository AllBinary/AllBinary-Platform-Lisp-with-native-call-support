;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SelectRTSLayerVisitor (Visitor)
  ())

    
(defun SelectRTSLayerVisitor.jnew_0 ()
  (let ((this (make-instance 'SelectRTSLayerVisitor)))
    (SelectRTSLayerVisitor.jinit_0 this)
    this))

(defun SelectRTSLayerVisitor.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "Visitor" 0 this)
  (let ()
    (block jreturn nil))
  this)
(JR.inheritStatics "SelectRTSLayerVisitor" "Visitor")


(JR.classPackage "SelectRTSLayerVisitor" "org.allbinary.game.input")

