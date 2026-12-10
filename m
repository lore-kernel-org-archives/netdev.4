Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886645;
	b=bhq5qp5i4ZiCNA5+ktdkVWT54DbkGb2B/oaYLiikdztkgTAvrGNfsDsrMwsc5aDYJbW/
	 kJnIoh9UQv33f/T+vyUEypmnDu+OtjKuEDy24ToSyqey86XF8AUCE/4bdhD08sTflaNUV
	 H17N2CyXIFkJn0aLccWW3BTj6WZQQsvJB0MDyfExXI/pV5aGyVxc1Iyhx7c/d8KE13dHp
	 61F2Mq1exQzSK14H9Bn4kUCMxZesfsImbGGVY43pUnRv6LVbC93U1BFCC4VjyhMm2sxqt
	 soZiOb4Kiy314MDgzIxjeAp2hKnLssJ17VRVYVJD5tS1SslTTPaTeuw/V0a3qIiZgIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yAtOFRa3/ppgwRXRGe52LltYKBy41Kbyy2zwILdAqEs=;
	b=3s8i4OtliDyt/EJNcoPu/DFsBvaPxxKzKbAu8QtPJO3o59PQlDvRFPJ+brrpsodv9rCh
	 Hej9bsUPrsm4BnxYYmJZNL/V31YsCpeEpqKnoEWicZBgNzjjt2e0tfdUJT/h3qBpanbvZ
	 zMlEQY9sQXmr0AyWIVXDcfDiGTA2rjezkAJoQohyGqE/I7Jo8OrwlTOGHlCPKw0H5v9Ao
	 VX9PE4eYO8PrOZ+xuZVstWnDcSW6M0m2B4xDLgIqvStNeJwGwQRNgeHu/mt6oQfT1sqPT
	 4coNSzS0RXOhZn4FC99nCkowSe59u3aXWApwxnbfmodk7LGEYTylVU00ZKx9pllVeIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaCKrkSW;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F0B606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F0B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaCKrkSW
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso361432a12.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 23:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886644; x=1797491444; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yAtOFRa3/ppgwRXRGe52LltYKBy41Kbyy2zwILdAqEs=;
        b=BaCKrkSWq2BzHb2SKkab4gvDKrhbnWbmdH3E+JaAGQgojjpFxtjhpL9w9wkH01MuGl
         Z7JzIY7FsoAAYlYZSSZnnCpQPdDvzsuL+dQW18bqJU7znflXZUIeOmI9jJljPUbF4KtI
         Q6NOpy8/kttHGuYV+Pm/vofs1VPEz6OhU0QN9Jy6pB0wE/bR2sueTUb8eHpdr8cqhrO4
         exjQ3OSfiCTfIwpSCs+vj9E8jhCDEbF11gC4dutNzoe/JkeVaINqFFvmyQgeTlebswKm
         +HCxLzK5BhNXTmPbftl9BoNFHjwqjxmNwr+O1p9PQdPBjWewyDi2NAxEP6AqeFfS3JE6
         5Ppw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886644; x=1797491444;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAtOFRa3/ppgwRXRGe52LltYKBy41Kbyy2zwILdAqEs=;
        b=zi8kx3WVdu3lTSAVyBeEXfRRUgSrtOLypr0a1aJ4yfEkcjhpvqauCQQ93oepKlPy0T
         1P6C+9nZmaE+fodMZAFefcOvBJ6hb6bmts9NJIKvj4jBuqaeusgSIM95xs40eAIdiU6m
         eM0GunW8fiSNoQfuGQJWgutfY57LxFUQRYEkC3Ki3UoIWBhAL0usxrRTosO8UcK8Fh9L
         DBPBzLrUNKjFldsie45DS5YeJh1CaYOV53JrAAQIvHN/re/FmuzHTxlkd5aHLMhLL4mm
         G5KTjwLKFCWQ9XpB1QB2FSifY6ZOOliAM09YsvyQan1TW4iodE9FgMDnNk6y6SAfgWDn
         nqWQ==
X-Gm-Message-State: APuU4Z8BKU1gLi2/nQo8hqleVCeh+SAYnFBLBwW6ST0353jYpBbQLj8G
	XbJic3A7G/N7A+Bx6iUQdl9KfwFSDrT87XVQWYtO+IrfRwIDzR8MZyMz
X-Gm-Gg: AZFdTZdMW8Q2RkKJbuxf3DalbSHK2YTOko2jq9JupIW+BwFvhAhEfqGre8aUDLAcuNq
	JaZk+hPv5NhYYLNvnPZjotOSFCtvS0wQOF+dJgtiu6Mi30dehcPb4AXvK8wJ+apjNMBSadwecTj
	9owUfH/fcRH7NZRVKch+rE10ISQUcj9rwlTvEO9ISIgY0FNte3oJpkdvEx0fpjWBc2XysA9Idz7
	tXEW9u0Iar1Fsc8PxWK4G1IbDekR0NUnPaSg9IZXxhray+pu2Ib7Gj+Qn1O/P7jSLm+3yvYpERB
	4jk+6zZRY1Hh54d2JBdRH6l+/6Fx5L3wQXI8OfdiVYlr73nRFv+gPfa/aHBdrcs9TvihXNKmx1P
	3hMVd7X9C7Z9LqLBMO6eGE7KX2brZLv338mzTixBG3NJznYeEIG7sfzsULc1A0gihCqOh9zXClE
	9ud47v3C6tFL7adBROAHreb0sI4ghTzTmnyf4nTSIb6n1WishDh6YQ0MM2acguyOlKd73D4hTe5
	d1doLT10SHxd5gJjM1rrkDdhi4yjy8FOhC57p6qRLspV+TNfKN698HxQKa/Hr/btRjierSqllpu
	fECCtLljzFbGJVqkOQxsUSGFngN7dU67UFMAPuVOVLT3oIDjBYxUzn7XMj50R5h9ozieRBv8Ov6
	D7TkjX6XJsPZMekcHLGPbVP2llO3Nw58cGbiWKMNSuxNF2Ok0hXMIcao=
X-Received: by 2002:a05:6a21:2d92:b0:3e2:d2d5:68c5 with SMTP id adf61e73a8af0-41db2bf4a6bmr1527375637.49.1796886644013;
        Wed, 09 Dec 2026 23:10:44 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b59sm2952878a12.14.2026.12.09.23.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:10:43 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Thu, 10 Dec 2026 16:10:22 +0900
Subject: [PATCH net-next v6 2/2] rust: net: phy: pass &Device to suspend,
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
Message-Id: <20261210-exp-phy-rs-maybelocked-v6-2-9906ef758ec7@gmail.com>
References: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com>
In-Reply-To: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com>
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

Pass a `&Device` instead, and document that genphy_suspend(), which
takes the MDIO bus lock, deadlocks in `read_mmd` and `write_mmd`. Update
ax88796b_rust, the only user of `suspend`; it only calls
genphy_suspend().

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
index f0b1e3e91b14..445321a0471d 100644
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
+            // SAFETY: `phydev` and its `mdio.dev` are valid for the duration of the callback.
+            // `phy_suspend()` does not take `phy_device->lock`, and `phy_state_machine()` calls it
+            // right after dropping the lock, so this gets a `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             T::suspend(dev)?;
             Ok(0)
         })
@@ -447,10 +447,10 @@ impl<T: Driver> Adapter<T> {
         regnum: u16,
     ) -> i32 {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call. `phy_device->drv` is set, see `Device`.
-            let dev = unsafe { Device::from_raw_mut(phydev) };
+            // SAFETY: `phydev` and its `mdio.dev` are valid for the duration of the callback.
+            // PHYLIB calls this with the MDIO bus lock held but not necessarily
+            // `phy_device->lock`, so this gets a `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             // CAST: the C side verifies devnum < 32.
             let ret = T::read_mmd(dev, devnum as u8, regnum)?;
             Ok(ret.into())
@@ -467,10 +467,10 @@ impl<T: Driver> Adapter<T> {
         val: u16,
     ) -> i32 {
         from_result(|| {
-            // SAFETY: This callback is called only in contexts
-            // where we hold `phy_device->lock`, so the accessors on
-            // `Device` are okay to call. `phy_device->drv` is set, see `Device`.
-            let dev = unsafe { Device::from_raw_mut(phydev) };
+            // SAFETY: `phydev` and its `mdio.dev` are valid for the duration of the callback.
+            // PHYLIB calls this with the MDIO bus lock held but not necessarily
+            // `phy_device->lock`, so this gets a `&Device`.
+            let dev = unsafe { Device::from_raw(phydev) };
             T::write_mmd(dev, devnum as u8, regnum, val)?;
             Ok(0)
         })
@@ -626,7 +626,7 @@ fn read_status(_dev: &mut Device) -> Result<u16> {
     }
 
     /// Suspends the hardware, saving state if needed.
-    fn suspend(_dev: &mut Device) -> Result {
+    fn suspend(_dev: &Device) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
@@ -636,12 +636,18 @@ fn resume(_dev: &mut Device) -> Result {
     }
 
     /// Overrides the default MMD read function for reading a MMD register.
-    fn read_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16) -> Result<u16> {
+    ///
+    /// PHYLIB calls this with the MDIO bus lock held, so calling [`Device::genphy_suspend`], which
+    /// takes the MDIO bus lock, here deadlocks.
+    fn read_mmd(_dev: &Device, _devnum: u8, _regnum: u16) -> Result<u16> {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
     /// Overrides the default MMD write function for writing a MMD register.
-    fn write_mmd(_dev: &mut Device, _devnum: u8, _regnum: u16, _val: u16) -> Result {
+    ///
+    /// PHYLIB calls this with the MDIO bus lock held, so calling [`Device::genphy_suspend`], which
+    /// takes the MDIO bus lock, here deadlocks.
+    fn write_mmd(_dev: &Device, _devnum: u8, _regnum: u16, _val: u16) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 

-- 
2.54.0

