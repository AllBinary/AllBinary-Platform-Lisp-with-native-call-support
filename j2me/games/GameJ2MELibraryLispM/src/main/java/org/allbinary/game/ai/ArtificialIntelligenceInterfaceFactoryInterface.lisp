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
;;;; package org.allbinary.game.ai

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ArtificialIntelligenceInterfaceFactoryInterface (JObject)
  ())

(defun ArtificialIntelligenceInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'ArtificialIntelligenceInterfaceFactoryInterface)))
    (ArtificialIntelligenceInterfaceFactoryInterface.jinit_0 this)
    this))

(defun ArtificialIntelligenceInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (defgeneric jm_getInstance_3 (this p1 p2 p3)))
(defmethod jm_getInstance_3 ((this ArtificialIntelligenceInterfaceFactoryInterface) _hashtable _ownerLayerInterface _gameInput)
  (declare (ignorable this _hashtable _ownerLayerInterface _gameInput))
  (error (JR.newException "AbstractMethodError" "getInstance")))


(JR.classPackage "ArtificialIntelligenceInterfaceFactoryInterface" "org.allbinary.game.ai")

