;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.building

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BuildingInfoHudPaintable (SelectionHudPaintable)
  ((f_logUtil :initform nil)
   (f_HEALTH :initform nil)
   (f_productivityHud :initform nil)
   (f_efficiencyHud :initform nil)
   (f_healthHud :initform nil)
   (f_maxHealthHud :initform nil)
   (f_rtsLayer :initform nil)
   (f_currentHealth :initform 0)))

(defclass BuildingInfoHudPaintable_BuildingNumberHud (NumberStringHud)
  ((f_baseTextX :initform 0)
   (f_baseY :initform 0)
   (f_row :initform 0)
   (f_prefixLength :initform 0)
   (f_positionBeforeMeasurement :initform nil)))

        
(defun BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 (_label _maximum _basicHudFactory _basicColor _baseTextX _baseY _row _prefixLength _positionBeforeMeasurement)
  (declare (ignorable _label _maximum _basicHudFactory _basicColor _baseTextX _baseY _row _prefixLength _positionBeforeMeasurement))
  (let ((this (make-instance 'BuildingInfoHudPaintable_BuildingNumberHud)))
    (BuildingInfoHudPaintable_BuildingNumberHud.jinit_9 this _label _maximum _basicHudFactory _basicColor _baseTextX _baseY _row _prefixLength _positionBeforeMeasurement)
    this))

(defun BuildingInfoHudPaintable_BuildingNumberHud.jinit_9 (this _label _maximum _basicHudFactory _basicColor _baseTextX _baseY _row _prefixLength _positionBeforeMeasurement)
  (declare (ignorable this _label _maximum _basicHudFactory _basicColor _baseTextX _baseY _row _prefixLength _positionBeforeMeasurement))
  (let ()
    (block jreturn
            (progn (JR.superInit "NumberStringHud" 6 this _label _maximum (slot-value _basicHudFactory 'f_ABSOLUTE) (slot-value _basicHudFactory 'f_HORIZONTAL) 0 _basicColor)
        
        
        
        
         nil)
            (setf (slot-value this 'f_baseTextX) _baseTextX)
            (setf (slot-value this 'f_baseY) _baseY)
            (setf (slot-value this 'f_row) _row)
            (setf (slot-value this 'f_prefixLength) _prefixLength)
            (setf (slot-value this 'f_positionBeforeMeasurement) _positionBeforeMeasurement)))
  this)

        
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this BuildingInfoHudPaintable_BuildingNumberHud) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
            (if (not (slot-value this 'f_positionBeforeMeasurement))
                (progn
                (call-next-method this _graphics)))
            (setf _font (jm_getFont_0 _graphics))
            (setf (slot-value this 'f_updateMaxWidth) (JR.i32 (+ (slot-value this 'f_baseTextX) (JR.i32 (* (slot-value this 'f_prefixLength) (jm_getHeight_0 _font))))))
            (setf (slot-value this 'f_updateMaxHeight) (JR.i32 (+ (slot-value this 'f_baseY) (JR.i32 (* (slot-value this 'f_row) (jm_getHeight_0 _font))))))
            (if (slot-value this 'f_positionBeforeMeasurement)
                (progn
                (call-next-method this _graphics))))))
(JR.inheritStatics "BuildingInfoHudPaintable_BuildingNumberHud" "NumberStringHud")


(defvar BuildingInfoHudPaintable.jcell_instance :jnone)
(defun BuildingInfoHudPaintable.jstatic_instance ()
  (when (eq BuildingInfoHudPaintable.jcell_instance :jnone) (setf BuildingInfoHudPaintable.jcell_instance (BuildingInfoHudPaintable.jnew_0)))
  BuildingInfoHudPaintable.jcell_instance)
(defun (setf BuildingInfoHudPaintable.jstatic_instance) (value) (setf BuildingInfoHudPaintable.jcell_instance value))

    
(defun BuildingInfoHudPaintable.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (BuildingInfoHudPaintable.jstatic_instance)))))

    
(defun BuildingInfoHudPaintable.jnew_0 ()
  (let ((this (make-instance 'BuildingInfoHudPaintable)))
    (BuildingInfoHudPaintable.jinit_0 this)
    this))

(defun BuildingInfoHudPaintable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "SelectionHudPaintable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_HEALTH) "Health:")
    
    
    
    
    (setf (slot-value this 'f_rtsLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (setf (slot-value this 'f_currentHealth) 0)
  (let (_numberStringHudFactory _productivityHud _efficiencyHud _healthHud _maxHealthHud _basicHudFactory _basicColor _textX _y _commonStrings)
  (declare (ignorable _numberStringHudFactory _productivityHud _efficiencyHud _healthHud _maxHealthHud _basicHudFactory _basicColor _textX _y _commonStrings))
    (block jreturn
        (setf _numberStringHudFactory (NumberStringHudFactory.jm_getInstance_0))
        (setf _productivityHud (slot-value _numberStringHudFactory 'f_NULL_NUMBER_STRING_HUD))
        (setf _efficiencyHud (slot-value _numberStringHudFactory 'f_NULL_NUMBER_STRING_HUD))
        (setf _healthHud (slot-value _numberStringHudFactory 'f_NULL_NUMBER_STRING_HUD))
        (setf _maxHealthHud (slot-value _numberStringHudFactory 'f_NULL_NUMBER_STRING_HUD))
        (handler-case (progn
            (setf _basicHudFactory (BasicHudFactory.jm_getInstance_0))
            (setf _basicColor (jm_getBasicColorP_0 this))
            (setf _textX (slot-value this 'f_textX))
            (setf _y (slot-value this 'f_y))
            (setf _productivityHud (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 "Productivity:" 999 _basicHudFactory _basicColor _textX _y 1 0 t))
            (setf _efficiencyHud (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 "Efficiency:" 999 _basicHudFactory _basicColor _textX _y 2 0 nil))
            (setf _healthHud (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 (slot-value this 'f_HEALTH) 99999 _basicHudFactory _basicColor _textX _y 3 0 t))
            (setf _maxHealthHud (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 "/ " 99999 _basicHudFactory _basicColor _textX _y 3 (JR.i32 (+ (length (slot-value this 'f_HEALTH)) 1)) nil)))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_CONSTRUCTOR) _e))))
        (setf (slot-value this 'f_productivityHud) _productivityHud)
        (setf (slot-value this 'f_efficiencyHud) _efficiencyHud)
        (setf (slot-value this 'f_healthHud) _healthHud)
        (setf (slot-value this 'f_maxHealthHud) _maxHealthHud)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this BuildingInfoHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let (_font _totalLength)
  (declare (ignorable _font _totalLength))
    (block jreturn
        (setf _font (jm_getFont_0 _graphics))
        (setf _totalLength (JR.i32 (+ (length (slot-value this 'f_HEALTH)) (jm_getTotalDigits_1 (MathUtil.jm_getInstance_0) (slot-value this 'f_currentHealth)))))
        (jm_setX_1 (slot-value this 'f_maxHealthHud) (JR.i32 (+ (slot-value this 'f_textX) (MyFontProcessor.jm_defaultStringWidth_2 _font _totalLength))))
        (setf (slot-value this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (defgeneric jm_setBasicColorP_1 (this p1)))
(defmethod jm_setBasicColorP_1 ((this BuildingInfoHudPaintable) _basicColor)
  (declare (ignorable this _basicColor))
  (let ()
    (block jreturn
        (call-next-method this _basicColor)
        (jm_setBasicColorP_1 (slot-value this 'f_productivityHud) _basicColor)
        (jm_setBasicColorP_1 (slot-value this 'f_efficiencyHud) _basicColor)
        (jm_setBasicColorP_1 (slot-value this 'f_healthHud) _basicColor)
        (jm_setBasicColorP_1 (slot-value this 'f_maxHealthHud) _basicColor))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this BuildingInfoHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (call-next-method this _graphics)
        (jm_process_1 (slot-value this 'f_myFontProcessor) _graphics)
        (jm_paint_1 (slot-value this 'f_productivityHud) _graphics)
        (jm_paint_1 (slot-value this 'f_efficiencyHud) _graphics)
        (jm_paint_1 (slot-value this 'f_healthHud) _graphics)
        (jm_paint_1 (slot-value this 'f_maxHealthHud) _graphics)
        (jm_paintXY_3 (jm_getAnimationInterface_0 this) _graphics (slot-value this 'f_imageX) (slot-value this 'f_y)))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (defgeneric jm_updateSelectionInfo_0 (this)))
(defmethod jm_updateSelectionInfo_0 ((this BuildingInfoHudPaintable))
  (declare (ignorable this))
  (let (_buildingLayer)
  (declare (ignorable _buildingLayer))
    (block jreturn
        (setf _buildingLayer (slot-value this 'f_rtsLayer))
        (jm_setName_1 this (jm_getName_0 _buildingLayer))
        (jm_setAnimationInterface_1 this (jm_getVerticleBuildAnimationInterface_0 _buildingLayer))
        (jm_set_1 (slot-value this 'f_productivityHud) (jm_getProductivity_0 _buildingLayer))
        (jm_set_1 (slot-value this 'f_efficiencyHud) (JR.idiv (jm_getEfficiency_0 _buildingLayer) 100))
        (setf (slot-value this 'f_currentHealth) (jm_getHealth_0 (jm_getHealthInterface_0 _buildingLayer)))
        (jm_set_1 (slot-value this 'f_healthHud) (slot-value this 'f_currentHealth))
        (setf (slot-value this 'f_myFontProcessor) (slot-value this 'f_updateMyFontProcessor))
        (jm_set_1 (slot-value this 'f_maxHealthHud) (jm_getMaxHealth_0 (jm_getHealthInterface_0 _buildingLayer))))))

    
(unless (fboundp 'jm_setRtsLayer_1) (defgeneric jm_setRtsLayer_1 (this p1)))
(defmethod jm_setRtsLayer_1 ((this BuildingInfoHudPaintable) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_rtsLayer) _rtsLayer))))
(JR.inheritStatics "BuildingInfoHudPaintable" "SelectionHudPaintable")


(JR.classPackage "BuildingInfoHudPaintable" "org.allbinary.game.layer.building")

