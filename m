Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121084;
	b=BMFjvuofXM8x3g5oo5s2BdjkFwWQLYTovC+UGl6jVvyK8cKAzf04mZuMEgCnO/iRpybe
	 790FD0LYWHlAE4w78qKza0VNFDGDblORYyCXMd0K+v+xWMaT6Tad7RfEVDqDBf1SS6VR/
	 EzXix7iyDFIs6lzeDfOt7J7Pg8NInFhIPy8LOR/rKBsg5AVJTJvwJ+RM8TKRYuWgnwDWV
	 QZVA47BefcFel5IiI7vTin8ysRphCAEbCvfNs8jQveoLP9Q3ycLQmA8VBjyLGdgmPu+63
	 c6bEIzR20I+/SNodH0p7b4QL1MTePn2GqSU/vtwaJ7LzgtNuG97iDwFtVvzH2Hjn3RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rkGb/IFgy6BbMNYG3NgtV3g0ecli/xlCuDJdAy0fg8g=;
	b=5kJSz7HexTX8QMlpbdnDdFUpkV/vw2eXr0XNVqWET4nOu42PZrggsUflSGODhYiAaXAb
	 VAPSWtpjBUJMYfmBFFNFatqejdVAzXnnIm+ogoR7dPgRyJC7fr0XXNu+FJG6BifqbO13+
	 YW4LGZEQUUzSZ9lw8hTertJMwag0pLzsw2WYbwOwcge+t6LpAJ824SAJHAAaacMBC52i6
	 6Np37X0jJNzEnS40vJ9PNIZwy9NT2/+TbtRCAUkwCrDe7iaGInR3kKDV+ZG8RKsY71zuQ
	 NODjdMveiI+UFhdcID/T1ySqRugHj7MowbCeQT8kY2eR0ANOEcbJMQDu1IT19tjuDhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXsnC+ar;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AE7606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXsnC+ar
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so4939928eec.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121083; x=1797725883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rkGb/IFgy6BbMNYG3NgtV3g0ecli/xlCuDJdAy0fg8g=;
        b=IXsnC+arIMBpNpzfoZ/z8Q5iz7qVW+VxRGWSXvZrkPdoaVwWxA01REZuZ4siWJsHV3
         0vHTMaVn/DW4vJFRMnF4COsxWI5Ai31S2+d3N5ORAos7yPNq7vdJ+J8iyTNuRrlQojlk
         7d1Uz9z5qs1nUYnTUC6WLbbP+qrDceHg1uaWcaGsONrpGe4eOvCl30SM3dnOkZi6yGEz
         vQ4aMyQHmmPftrrM9+X6cSargo4GurDKkrw996YP8w/vcDaneSpm7xUXmgJgPpH+JfY9
         QwJoAuj3dLhby92KiAvYXFc0DSSInjn0oUO7wOjdxLRokyiDjkZVLKesS2H/FoUruUNK
         x6xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121083; x=1797725883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkGb/IFgy6BbMNYG3NgtV3g0ecli/xlCuDJdAy0fg8g=;
        b=iX9cKZ2xsDBFatzoWn+VaIVg6Gdu5folWQvoDeR3lDak+Qe2o1RIvBQfrqlCBUsaUJ
         eKHJ1wLFeBOSn3Wq069kT9a10SNG22nvaANNTHcGM+1mLSlLIXVv/2Bav2IlPtUjv6kT
         jsl/poNy5fgLMc/RUzkv6F7A/GQ+oXOgMq75Tfg1+ihqOyFf5FiJowX8QyN2nfzBilpu
         opC64geFk6Ya4T7CltSsqAj/wzBO/zm3fk7v7WrO3Ij6HDgw8Rjw9lgANAJdVecsZ9b4
         TzHeX099qsGSuG3r8vBSuGin29iiEwFyM/4IIJU+uH3M8QwlgLFOeUDqRICvvwjLYsSb
         R2sA==
X-Forwarded-Encrypted: i=1; AL+hErHJzwB/4uxF4eLDJ9bbZHP8hxkdohpMlgXyGIZEUY4v8f/e+TrXMDELJKTWlJ7r5JQ2gPKYBc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5/5xy8slZdVPloyhm8z0pm1lPrMxlyYQX8yBhz2x5Ppsy7bMK
	ywTcyGM1SlwkIM8Fm7K4J0uVmsCs4l2m92rqeCXgPEwSSLHXbita859q
X-Gm-Gg: AZFdTZed6tXdxTEIGrA6R1O9nwUQQyNlLKQfphTzT1SYfKpN0mVup+xwl6hK1kiW9q0
	rfIf8HPmmFe/ZSPbhHxdqHmZwG9RtJjLqjRgf1Bfn1cFK8wNC3JiIXygOTQ6fnVmYVi++AC+GXV
	hpSzY4pLIPNw8qWfcyc8rmExesKm7AS/yaXiU9Ctv9uZPsYgL/AaOUeOedgG7P4G3XsgazlYL0o
	7qvK92wUEPjFnRwzQYRjeIBqP3P6tgPTDGvqvG4fHi5e5z5dRg+81Ppdx/3buKrcDrSmAxjOS6a
	NsI9xWU6Mildcdoc0m+RLaU2q8ir3V5vYxNb5hm12yFJ6qbW/IVeFZ+p+D5j00wopQpYiC5tPZ9
	zjjpoXsJKLijv726LdedpVoZZKQBCL7YnnUV3ULmXw+bvwNXR2CzvwkoC6NXPeWdVmpjO6r0oTd
	EBoZpUxXm02TjixapnBkT1Dfly3p652eopbGKnv1ZWLVmX1OVJI0ok45YxYrd+VfM9IeRMxEHDK
	4pDwGxaUCXOLhnHQby+FcvP33s1OG0eHe+MWKn2QiIdtlEHCxaP2UEX4wzfZukYO//CbvRmT150
	wQWpyrUa6F7pEcEGsJi3+FT7wm4E7oZUIRIEPnpLn7a6CgBeFLYQ0hNwp5cGcQ/lSyU=
X-Received: by 2002:a05:693c:25cc:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-389fc98fa94mr2035841eec.37.1797121082250;
        Sat, 12 Dec 2026 16:18:02 -0800 (PST)
Received: from localhost.localdomain ([2001:5a8:68e:7200:c599:7c78:4d5f:6e9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm9272949c88.7.2026.12.12.16.18.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:18:01 -0800 (PST)
From: Kyle Stanfield <kylesonfon@gmail.com>
To: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	netdev@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: Trevor Gross <tmgross@umich.edu>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-kernel@vger.kernel.org,
	Kyle Stanfield <kylesonfon@gmail.com>
Subject: [PATCH net-next] rust: net: phy: mark trivial C wrappers as inline
Date: Sat, 12 Dec 2026 16:16:21 -0800
Message-ID: <20261213001621.353-1-kylesonfon@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When building with CONFIG_RUST_PHYLIB_ABSTRACTIONS=y, the following
trivial C wrapper functions in phy.rs and phy/reg.rs are emitted in
vmlinux:

  T <kernel::net::phy::Device>::read_paged
  T <kernel::net::phy::Device>::resolve_aneg_linkmode
  T <kernel::net::phy::Device>::genphy_soft_reset
  T <kernel::net::phy::Device>::init_hw
  T <kernel::net::phy::Device>::start_aneg
  T <kernel::net::phy::Device>::genphy_resume
  T <kernel::net::phy::Device>::genphy_suspend
  T <kernel::net::phy::Device>::genphy_update_link
  T <kernel::net::phy::Device>::genphy_read_lpa
  T <kernel::net::phy::Device>::genphy_read_abilities
  T <kernel::net::phy::Registration as core::ops::drop::Drop>::drop
  T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::read
  T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::write
  T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::read_status
  T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::read
  T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::write
  T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::read_status

These methods are simple wrappers around C phylib / mdiobus functions.
Mark them #[inline] so callers invoke the C function directly.

After this change, none of these symbols are emitted when running
`nm vmlinux | grep ' _R' | rustfilt | grep 'net::phy'`.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
---
 rust/kernel/net/phy.rs     | 11 +++++++++++
 rust/kernel/net/phy/reg.rs |  6 ++++++
 2 files changed, 17 insertions(+)

diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
index c4e7b1d6c..fd795a0b0 100644
--- a/rust/kernel/net/phy.rs
+++ b/rust/kernel/net/phy.rs
@@ -189,6 +189,7 @@ pub fn write<R: reg::Register>(&mut self, reg: R, val: u16) -> Result {
     }
 
     /// Reads a paged register.
+    #[inline]
     pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -199,6 +200,7 @@ pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
     }
 
     /// Resolves the advertisements into PHY settings.
+    #[inline]
     pub fn resolve_aneg_linkmode(&mut self) {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -207,6 +209,7 @@ pub fn resolve_aneg_linkmode(&mut self) {
     }
 
     /// Executes software reset the PHY via `BMCR_RESET` bit.
+    #[inline]
     pub fn genphy_soft_reset(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -215,6 +218,7 @@ pub fn genphy_soft_reset(&mut self) -> Result {
     }
 
     /// Initializes the PHY.
+    #[inline]
     pub fn init_hw(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -223,6 +227,7 @@ pub fn init_hw(&mut self) -> Result {
     }
 
     /// Starts auto-negotiation.
+    #[inline]
     pub fn start_aneg(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -231,6 +236,7 @@ pub fn start_aneg(&mut self) -> Result {
     }
 
     /// Resumes the PHY via `BMCR_PDOWN` bit.
+    #[inline]
     pub fn genphy_resume(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -239,6 +245,7 @@ pub fn genphy_resume(&mut self) -> Result {
     }
 
     /// Suspends the PHY via `BMCR_PDOWN` bit.
+    #[inline]
     pub fn genphy_suspend(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -252,6 +259,7 @@ pub fn genphy_read_status<R: reg::Register>(&mut self) -> Result<u16> {
     }
 
     /// Updates the link status.
+    #[inline]
     pub fn genphy_update_link(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -260,6 +268,7 @@ pub fn genphy_update_link(&mut self) -> Result {
     }
 
     /// Reads link partner ability.
+    #[inline]
     pub fn genphy_read_lpa(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -268,6 +277,7 @@ pub fn genphy_read_lpa(&mut self) -> Result {
     }
 
     /// Reads PHY abilities.
+    #[inline]
     pub fn genphy_read_abilities(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -669,6 +679,7 @@ pub fn register(
 }
 
 impl Drop for Registration {
+    #[inline]
     fn drop(&mut self) {
         // SAFETY: The type invariants guarantee that `self.drivers` is valid.
         // So it's just an FFI call.
diff --git a/rust/kernel/net/phy/reg.rs b/rust/kernel/net/phy/reg.rs
index 80e22c264..2469e05a8 100644
--- a/rust/kernel/net/phy/reg.rs
+++ b/rust/kernel/net/phy/reg.rs
@@ -104,6 +104,7 @@ pub const fn vendor_specific<const N: u8>() -> Self {
 impl private::Sealed for C22 {}
 
 impl Register for C22 {
+    #[inline]
     fn read(&self, dev: &mut Device) -> Result<u16> {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Device`.
@@ -116,6 +117,7 @@ fn read(&self, dev: &mut Device) -> Result<u16> {
         Ok(ret as u16)
     }
 
+    #[inline]
     fn write(&self, dev: &mut Device, val: u16) -> Result {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Device`.
@@ -126,6 +128,7 @@ fn write(&self, dev: &mut Device, val: u16) -> Result {
         })
     }
 
+    #[inline]
     fn read_status(dev: &mut Device) -> Result<u16> {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -196,6 +199,7 @@ pub fn new(devad: Mmd, regnum: u16) -> Self {
 impl private::Sealed for C45 {}
 
 impl Register for C45 {
+    #[inline]
     fn read(&self, dev: &mut Device) -> Result<u16> {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Device`.
@@ -206,6 +210,7 @@ fn read(&self, dev: &mut Device) -> Result<u16> {
         Ok(ret as u16)
     }
 
+    #[inline]
     fn write(&self, dev: &mut Device, val: u16) -> Result {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Device`.
@@ -215,6 +220,7 @@ fn write(&self, dev: &mut Device, val: u16) -> Result {
         })
     }
 
+    #[inline]
     fn read_status(dev: &mut Device) -> Result<u16> {
         let phydev = dev.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
-- 
2.54.0 (Apple Git-157)

