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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PlayerOwnedRTSLayers (JObject)
  ((f_rtsLayerList :initform nil)))

(defun PlayerOwnedRTSLayers.jnew_0 ()
  (let ((this (make-instance 'PlayerOwnedRTSLayers)))
    (PlayerOwnedRTSLayers.jinit_0 this)
    this))

(defun PlayerOwnedRTSLayers.jinit_0 (this)
    (setf (slot-value this 'f_rtsLayerList) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this PlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "All: ")
        (jm_appendint_1 _stringBuffer (jm_size_0 (slot-value this 'f_rtsLayerList)))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))


(JR.classPackage "PlayerOwnedRTSLayers" "org.allbinary.game.layer")

