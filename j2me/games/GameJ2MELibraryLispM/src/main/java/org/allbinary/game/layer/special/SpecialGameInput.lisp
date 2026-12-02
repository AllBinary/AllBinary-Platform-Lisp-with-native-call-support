;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer.special

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SpecialGameInput (JObject)
  ())

(defun SpecialGameInput.jnew_0 ()
  (let ((this (make-instance 'SpecialGameInput)))
    (SpecialGameInput.jinit_0 this)
    this))

(defun SpecialGameInput.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_up_0) (defgeneric jm_up_0 (this)))
(defmethod jm_up_0 ((this SpecialGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_down_0) (defgeneric jm_down_0 (this)))
(defmethod jm_down_0 ((this SpecialGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_right_0) (defgeneric jm_right_0 (this)))
(defmethod jm_right_0 ((this SpecialGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_left_0) (defgeneric jm_left_0 (this)))
(defmethod jm_left_0 ((this SpecialGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_strafeLeft_0) (defgeneric jm_strafeLeft_0 (this)))
(defmethod jm_strafeLeft_0 ((this SpecialGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_strafeRight_0) (defgeneric jm_strafeRight_0 (this)))
(defmethod jm_strafeRight_0 ((this SpecialGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_fire_2) (defgeneric jm_fire_2 (this p1 p2)))
(defmethod jm_fire_2 ((this SpecialGameInput) _layerManager _gameKeyEvent)
  (declare (ignorable this _layerManager _gameKeyEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_special1_2) (defgeneric jm_special1_2 (this p1 p2)))
(defmethod jm_special1_2 ((this SpecialGameInput) _layerManager _gameKeyEvent)
  (declare (ignorable this _layerManager _gameKeyEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_special2_2) (defgeneric jm_special2_2 (this p1 p2)))
(defmethod jm_special2_2 ((this SpecialGameInput) _layerManager _gameKeyEvent)
  (declare (ignorable this _layerManager _gameKeyEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_special3_2) (defgeneric jm_special3_2 (this p1 p2)))
(defmethod jm_special3_2 ((this SpecialGameInput) _layerManager _gameKeyEvent)
  (declare (ignorable this _layerManager _gameKeyEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_special4_2) (defgeneric jm_special4_2 (this p1 p2)))
(defmethod jm_special4_2 ((this SpecialGameInput) _layerManager _gameKeyEvent)
  (declare (ignorable this _layerManager _gameKeyEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_special5_2) (defgeneric jm_special5_2 (this p1 p2)))
(defmethod jm_special5_2 ((this SpecialGameInput) _layerManager _gameKeyEvent)
  (declare (ignorable this _layerManager _gameKeyEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this SpecialGameInput) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_paintThreed_1) (defgeneric jm_paintThreed_1 (this p1)))
(defmethod jm_paintThreed_1 ((this SpecialGameInput) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "SpecialGameInput" "SpecialGameInputInterface")


(JR.classPackage "SpecialGameInput" "org.allbinary.game.layer.special")

