Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601213;
	b=uBPqibiIhgaTsHTiihO32Qo/2+tW/W4xS6GauKQSB0fYksn6Ii9Pbq41SC1BLcUAXouL
	 kUIBYllcNZj1DlD1XGA+CU4Ght55RJdILdFOTJwGu5LN1pemb+vabdEoo6pcL2RYX9lBV
	 CxVzWKPGmSoud0gF/wVQo+82BYNKUdDyLoxdHwdjX8rElg1yPU+O7GxeOrVtFYCeGgWIR
	 zreTd1Zpqtw3iiqe+W/sY7JreBJmqOm+5YE+e0hRyXp7RgjhLQU3Oh59iEF4gEW/m7KRW
	 R8w9Cy942Jr0ZHKdHRFBOIaK0R1bWlCclsvCT2itLdJ4sNL2BeoDmJ2IdpAtYXlKkkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ju3IuFxRVT9kvJBWg51EHwbz/+CcAiKvOx+8Zo8jiG0=;
	b=ZnY4yGioNpJfB52YB5xnjji0cwC0a3rkWoQ7YP11fyBI009qhAtiSU8kEkCp2i5Il5OG
	 nowMQfXdWtMCeeakzcgsBuq68Fh9rkJuj9idOGuDHd0otg/LVSJf1+tFEIJLUnU2sZR8Q
	 DJZS49CRaFpxA9Pa7Pi2uTBzp/stykqihikE2XABhivULL1q1h4Cgmt8jZZnvB+Ci4Cxy
	 c9JFCnJ4O3KtIHcilyP3OcHfvLqn8/sRXBK+NrdemgOVFLHU17rJUug9TBSyy3j4kjjeF
	 h6Ct/8sqzY4tl+GG8Ru3fcdZsnfhRIqyAVTL0FjkbQWAGUtM/B2qQAHVPJCqE7g4Ypw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFP4oJjF;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A442606A333
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A442606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFP4oJjF
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1071824b3a.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601212; x=1797206012; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ju3IuFxRVT9kvJBWg51EHwbz/+CcAiKvOx+8Zo8jiG0=;
        b=RFP4oJjFgjKDMCcwcPTo8fSnXzAaNTk27rRtBhTmKEZ1YLKbkSXBKcZiq8n+Hpm6i4
         /eTRrcvgfiZyPW8OpXWXRzrkmwVr7Zt3mrWOZzrIBXFrK5f3er9P6oXJYYBm1Df1xMnp
         c5nD9VvEsN1okGeYhM/BhzY6ptahhpz2lq7H1nxMw3odQNzUPQBnT3I2JsgLx0iSgmyG
         6SJgTmOruLBROq8cvjqkyF7jIgdaGLvsM4Wqpk7v2SVy8d4d7+L10NXNXsa167to27xx
         cPzy3rn56qcHHWW6KZLpRNV0P8rAXJeQYLD9HzEfIUFRwmsuBtWy5krrpReBVVTZ6TyG
         5YSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601212; x=1797206012;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ju3IuFxRVT9kvJBWg51EHwbz/+CcAiKvOx+8Zo8jiG0=;
        b=e1tTvZ4M/RTddxttDPe7+VgFa0OMgAfumQhKEFyJWbSvECk7gQtq+DByXCRFJjbQXT
         w+s9FPzKVcWp95Tnb6WvX9pqv4XF1RXPCxIEMsj+kNal7znO3u3UAHWiccgvH2qDWw2a
         lo0sVNdbyAMgkfMoD96s7r0mSAgAlZptwQN4UvKoxXfzEhEH6U0fLsVWCfwirIUrlvMN
         K/DicIDDpPIvPUesSLdC15ubl6X0Zl1dKTkMr/a8Nz3QV4KpEU35B6NBjND0etRHfpsA
         lPE1510rsL00sB17qIyrnMhLb7I3xHdgY6xuXREQGYG+1BBoXo06TgcSPKR3HZQwZMwg
         gkZA==
X-Gm-Message-State: APuU4Z8G3jISw/d8kF/Gj0J+6Eo9ERwTH1F/ZEOtJr6syODVYtRWQZDB
	mxETnRrP6R220V+LKl/nLgRGLad5xXGJonR8hmn75W7RBvT4KMnRyELS
X-Gm-Gg: AZFdTZe6nqH6vZNp34LyI+krWiyH8IV4L360xhdD1/sw7gWrucDS1I/KLViF820dzW1
	vmUldaRMmktHUjt9+Trp/Q5iVCblBdEtzNrlT3/bRf3u1zlN5XSwzh3FyCf36hGpM/NBXLN56Dt
	WqYUkw1SjBw7qrZlY8YlG96uTANLlqH1OaoH+36HtWgexOvGvNp47SnobOrajq/Vaktuxyi0BPP
	TOgyBl4nab48/kuUlsYyaLGxgNo2D4v8pR3+jHPphdS3eAkvdA2WTgehQAAzos5FdOBjDSA/AG1
	Xek5yXefE///Irc1lmbeee1iYVASMvlmqeqXUnGzWhIpPgpxAe7VhGeVpHKJyp+NjQ8iPmlH1HV
	EjcYvtswAGDHqHMWcEVNnuA/JbqjKetWwdKnKAr8T/or/NJECjAZESsKzSwXF8JOFiN3r/nHRP2
	fMFWOYBsUyEn9+GcSz1rtgYGGg0NAUEjepDEb3g0Lxr3ZrI5UNIaqfOAgHvnrx93vQYtQIKOtYZ
	AGdsNiSUhe3kvfuU0ZmRHEFxdeauIEEg1FDcqPpPF02ej0glo8ps/1WiE+0k5V08j4FqS/RBM73
	NDkWw+in35Xa5fHV5pI9Ao9SA2bLV6qOmlkFtqeECCt+GoII3z2Mvhu71me5nLoWdqf2lAONcao
	PkwzE+1aK/WNzf8FtoTJ2kWyJnVOPjlsmJNddv5mX3KPcUNnCei0YplwkKkr6qNtKR9Eulv+b/O
	awm6lqWXK96b8=
X-Received: by 2002:a05:6a00:4c17:b0:8a0:76ea:36a2 with SMTP id d2e1a72fcca58-8de2eda9b8dmr7594150b3a.54.1796601211896;
        Sun, 06 Dec 2026 15:53:31 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm4727576b3a.9.2026.12.06.15.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:53:31 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Mon, 07 Dec 2026 08:52:58 +0900
Subject: [PATCH net-next v5 2/2] rust: net: phy: pass &Device to suspend,
 read_mmd and write_mmd
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exp-phy-rs-maybelocked-v5-2-d4aca7b67e1f@gmail.com>
References: <20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f@gmail.com>
In-Reply-To: <20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f@gmail.com>
To: FUJITA Tomonori <fujita.tomonori@gmail.com>, 
 Trevor Gross <tmgross@umich.edu>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

phy_suspend() calls `suspend` without `phy_device->lock`, also right
after the state machine drops it, and __phy_read_mmd() and
__phy_write_mmd() call `read_mmd` and `write_mmd` with the MDIO bus lock
held but not necessarily `phy_device->lock`. Yet these callbacks get a
`&mut Device` and can call methods such as set_speed() that rely on the
lock.

Pass a `&Device` instead, and document that methods taking the MDIO bus
lock deadlock in `read_mmd` and `write_mmd`. Update ax88796b_rust, the
only user of `suspend`; it only calls genphy_suspend().

Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 drivers/net/phy/ax88796b_rust.rs |  4 ++--
 rust/kernel/net/phy.rs           | 36 +++++++++++++++++++++---------------
 2 files changed, 23 insertions(+), 17 deletions(-)

diff --git a/drivers/net/phy/ax88796b_rust.rs b/drivers/net/phy/ax88796b_rust.rs
index 2d24628a4e58..890ae79d8561 100644
--- a/drivers/net/phy/ax88796b_rust.rs
+++ b/drivers/net/phy/ax88796b_rust.rs
@@ -77,7 +77,7 @@ fn read_status(dev: &mut phy::Device) -> Result<u16> {
         Ok(0)
     }
 
-    fn suspend(dev: &mut phy::Device) -> Result {
+    fn suspend(dev: &phy::Device) -> Result {
         dev.genphy_suspend()
     }
 
@@ -107,7 +107,7 @@ impl Driver for PhyAX88772C {
     const NAME: &'static CStr = c"Asix Electronics AX88772C";
     const PHY_DEVICE_ID: DeviceId = DeviceId::new_with_exact_mask(0x003b1881);
 
-    fn suspend(dev: &mut phy::Device) -> Result {
+    fn suspend(dev: &phy::Device) -> Result {
         dev.genphy_suspend()
     }
 
diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
index 6430725f4a55..e16c116fe188 100644
--- a/rust/kernel/net/phy.rs
+++ b/rust/kernel/net/phy.rs
@@ -375,10 +375,10 @@ impl<T: Driver> Adapter<T> {
     /// `phydev` must be passed by the corresponding callback in `phy_driver`.
     unsafe extern "C" fn suspend_callback(phydev: *mut bindings::phy_device) -> c_int {
         from_result(|| {
-            // SAFETY: The C core code ensures that the accessors on
-            // `Device` are okay to call even though `phy_device->lock`
-            // might not be held. `phy_device->drv` is set, see `Device`.
-            let dev = unsafe { Device::from_raw_mut(phydev) };
+            // SAFETY: `phydev` is valid for the duration of the callback. `phy_suspend()` does not
+            // take `phy_device->lock`, and `phy_state_machine()` calls it right after dropping the
+            // lock, so this gets a `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             T::suspend(dev)?;
             Ok(0)
         })
@@ -446,10 +446,10 @@ impl<T: Driver> Adapter<T> {
         regnum: u16,
     ) -> i32 {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call. `phy_device->drv` is set, see `Device`.
-            let dev = unsafe { Device::from_raw_mut(phydev) };
+            // SAFETY: `phydev` is valid for the duration of the callback. PHYLIB calls this with
+            // the MDIO bus lock held but not necessarily `phy_device->lock`, so this gets a
+            // `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             // CAST: the C side verifies devnum < 32.
             let ret = T::read_mmd(dev, devnum as u8, regnum)?;
             Ok(ret.into())
@@ -466,10 +466,10 @@ impl<T: Driver> Adapter<T> {
         val: u16,
     ) -> i32 {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call. `phy_device->drv` is set, see `Device`.
-            let dev = unsafe { Device::from_raw_mut(phydev) };
+            // SAFETY: `phydev` is valid for the duration of the callback. PHYLIB calls this with
+            // the MDIO bus lock held but not necessarily `phy_device->lock`, so this gets a
+            // `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             T::write_mmd(dev, devnum as u8, regnum, val)?;
             Ok(0)
         })
@@ -625,7 +625,7 @@ fn read_status(_dev: &mut Device) -> Result<u16> {
     }
 
     /// Suspends the hardware, saving state if needed.
-    fn suspend(_dev: &mut Device) -> Result {
+    fn suspend(_dev: &Device) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
@@ -635,12 +635,18 @@ fn resume(_dev: &mut Device) -> Result {
     }
 
     /// Overrides the default MMD read function for reading a MMD register.
-    fn read_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16) -> Result<u16> {
+    ///
+    /// PHYLIB calls this with the MDIO bus lock held, so calling a [`Device`] method that takes
+    /// the MDIO bus lock here deadlocks.
+    fn read_mmd(_dev: &Device, _devnum: u8, _regnum: u16) -> Result<u16> {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
     /// Overrides the default MMD write function for writing a MMD register.
-    fn write_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16, _val: u16) -> Result {
+    ///
+    /// PHYLIB calls this with the MDIO bus lock held, so calling a [`Device`] method that takes
+    /// the MDIO bus lock here deadlocks.
+    fn write_mmd(_dev: &Device, _devnum: u8, _regnum: u16, _val: u16) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 

-- 
2.54.0

