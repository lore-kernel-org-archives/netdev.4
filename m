Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718437;
	b=cn4eGKT0Ka7pcl0SOlKaXXAP9xeAcpkWB/EHnKi8BSy3vh7fXvJzQibjCypE7O47w0jf
	 Wz2Xv9ppGOuy3u8H+4Fjo4oArMbPX6bGFk5yEzPPuEKeE4SRkRCfSNy4iA9aCMPhq1+Xy
	 dtGFCnse7A5H8S2y4ILqGCTTcdO4HAip6QUBhhF2ZegffQ2bf67Ara4rPMbSLc8nNKBFz
	 hZ4ohP4Ck2gVjDvUFehCMGxFfw/uFwnh9fzSh6NOoZMHDmX0Spocd7MKEfBvo2e2OU/7+
	 y3T+wosmumVYZsj81B2EVy1Ykq1H0KRwuA1mCavL3F5f+kssdp84Ck/c7FyjtY5aVpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sbMt071qnEX9408X0shV1ZtsjPfx6eU2RTDdS6fQbJI=;
	b=0i3bLDGsdLGmOw5IUnCytYBmDwNvFf6oiFYPrwVVkGZUBfW1sYyRaaVb6VVkRvTZrNG5
	 VYtuSu3xgC4w6E1NifMIn9zVFRBbR2flvZS19PVMzfVNFIvqL0vZuzj5GFJviKVAgLLM1
	 N4OSfddWMJgDaWJ/EGGKxEV6ZgeFEAevNpUzTGaDrlwH2LlSeqbhhvN/f2zIR4dbz6HE2
	 p21kmkZb+l47MCKNmsiFBajp2qTdHogiovgEaEetIoquoiPh9KRSxDYYsDqxpRNaBkFYq
	 KSFiaOwGXG0yizLo0ugZwwVAs1swZAoFwd3L9c0cS/eUVhKHzI7zuUCIdAYUwlIxZWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzwzBbaz;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD6D606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 22:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD6D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzwzBbaz
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a43c0b706so5047737eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797718435; x=1798323235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sbMt071qnEX9408X0shV1ZtsjPfx6eU2RTDdS6fQbJI=;
        b=CzwzBbazzuShacuLmc4IWCDsW7BKfal/pdIqrEOqmkvRHMwRgKYFCaCYWUC1OEHsb7
         OMDnSF7P/gzilfAiIoK018UTmQ1LK0FIbObCQiE95wNKIV1oP+5JQGnS+NiD/qC4rk1I
         Az1+IEpNoc0V4P/KsUhuEfm5TUAFxucavcKnAd1BcZK+uzNwp6/zEwCMbVfSpGMI76Pr
         z7BnKEGFDYQ14nnBsee+KJKjXWg2ur5AYT+Tt5rIvnVuFbsWEiKTfUqq1shkM47fkguW
         DLzh6SnOm1iZi3xq+WtaG7P7rIBXRfjSi0t3aM51QB2dgIuOkCU4qhpc3BU/fxVOkZDn
         US4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797718435; x=1798323235;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sbMt071qnEX9408X0shV1ZtsjPfx6eU2RTDdS6fQbJI=;
        b=bM+9edZkUqvsFbnJyXTcWwgvQhsSuXrv7q0UrZlYg7GZFvMVpzDsFiE9kL/qUzW39O
         pGWYRSI+dss3PAcFbleTdcDQc7dhUCyidzroXVnd1Ag+SnR1LvUEMgj8qk06AiSAEu/9
         /EVjBONrAlyWbcAsyIPN4bgZqV7XxsH1FpDuZvzzu41n2Fnwbf8E4GOS87BuVnfXtIsI
         ZxL/nU90hf6ERzyCwycobSy8D2UWNzInjTGBo1z/01azTFyGzsKA8Gjz00p6EKdHLo6w
         BFc4J0vaopNX1Gvqgr6apoQMi1oGsEHRF6dOBphi1iE0F3GiWgNDch1HJ5zZC1ZJho3V
         9i7g==
X-Forwarded-Encrypted: i=1; AL+hErEqfvaHk0G6YgreGR+lsN6zzfTVuLo+hS8/nhL6+U+v/N8s0JvOcC/mY3WMPwgvzGQtyMbv8HI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb2HrvQX7qGfsLfLbvpr93HDXI0MuH6kU7ZQI6PdV6YH7vRzyD
	SaO0aEy00iXK/ShOWBIroWpShcrXJ0h1nag7aY+B+P/DW5axG6009lMR
X-Gm-Gg: AZFdTZfdU/zB41mp/07TlF7KVoZUQg6gCeCPzOKgsq/rD7UtVRtXhtf1jZ57+r3AWfE
	lOxLpgx4KmyJHVSqK5Fo8CxEICiindGMXBb1K8aEtJUF0S03kC82pEypenBRBalWrHFJzVF3sDU
	hJHkreKXZXYYBrRCFeSyaq2g3sHrsor2av7UhV9cXRbvFaKWJO+1ZxBlEq39uEpba13fpxsZ36I
	tPYGgqXMY3guk7X9Xq7XV/m0PzC+c3AiN1rf9fl6CBVFC4x6lxw1KMR7vzArOYE0atLZnAlx+/w
	z6yY2eD5SLFllhyjeIintOkCEN/v78YzXvNAueTFtQJH647wZFb/hd68+lS4gnxzBiJO5qaD3Dh
	vtWLdqRxppee4qma0PmaKPIqVVwIn+05Q+nN8lIFH83ZcUnM/+NtSTXU+x/0zpb6QUDOlo6Y81T
	3yP7ybQWw4oCGWPijVPxaseQee1xaGYD67+1zj5BBKNmjWHy3XFlNKWuOeI1cEviOeIAINybNQ6
	/cakrHZuL5XwtgW62oK99nDvUCbGuFQREwwXkUlQO2nEhxdLUE3ey1V0gwrbFLT5IRqjYAluB+r
	aHU+jeOmeBeDm2CmcmruQOTm77DhPNSPeEVMifws/ZSwE7d+72ZI/uImsdDiVz9CMMYdnovElxC
	JjtjekttCJde1vA==
X-Received: by 2002:a05:7300:5410:b0:387:4952:474c with SMTP id 5a478bee46e88-38a9a330797mr4107779eec.21.1797718434501;
        Sat, 19 Dec 2026 14:13:54 -0800 (PST)
Received: from localhost.localdomain ([2601:645:4500:6ea:f966:5e20:bdec:729b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm9763527eec.13.2026.12.19.14.13.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:13:54 -0800 (PST)
From: Kyle Stanfield <kylesonfon@gmail.com>
To: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	netdev@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>,
	Trevor Gross <tmgross@umich.edu>,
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
Subject: [PATCH net-next v3] rust: net: phy: mark trivial C wrappers as inline
Date: Sat, 19 Dec 2026 14:13:29 -0800
Message-ID: <20261219221329.9943-1-kylesonfon@gmail.com>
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

In Rust, each crate is a separate compilation unit. When compiling
a crate, rustc generates metadata (`.rmeta` files) describing
the crate's public interface for downstream crates.

Without `#[inline]`, non-generic functions are compiled into
standalone symbols in vmlinux in case a downstream crate
calls them without inlining. Marking them `#[inline]` places
their function bodies in the crate metadata, so callers in
other crates can inline them directly during compilation,
without involving the linker or emitting wrapper symbols in
vmlinux.

For C readers, Rust's `#[inline]` here is analogous to
defining a `static inline` wrapper in a header file instead
of a `.c` file with a forward declaration.

After this change, none of these symbols are emitted when running
`nm vmlinux | grep ' _R' | rustfilt | grep 'net::phy'`.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
Reviewed-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v3:
- Rebase onto net-next/main (resolve conflict with `genphy_suspend` and
  `read_paged` safety updates).
- Add Reviewed-by tags from FUJITA Tomonori, Andrew Lunn, and Andreas Hindborg.
- Link to v2: https://lore.kernel.org/netdev/20261218003816.72696-1-kylesonfon@gmail.com/

Changes in v2:
- Clarify in the commit message how Rust's `#[inline]` compares to a
  C `static inline` header definition, as suggested by Andrew Lunn.
  Thanks to Andrew, Alice, and Miguel for the review and explanation.
- Link to v1: https://lore.kernel.org/netdev/20261213001621.353-1-kylesonfon@gmail.com/

 rust/kernel/net/phy.rs     | 11 +++++++++++
 rust/kernel/net/phy/reg.rs |  6 ++++++
 2 files changed, 17 insertions(+)

diff --git a/rust/kernel/net/phy.rs b/rust/kernel/net/phy.rs
index 445321a04..428686fc0 100644
--- a/rust/kernel/net/phy.rs
+++ b/rust/kernel/net/phy.rs
@@ -214,6 +214,7 @@ pub fn write<R: reg::Register>(&mut self, reg: R, val: u16) -> Result {
     }
 
     /// Reads a paged register.
+    #[inline]
     pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object, and `phydev->drv` to a valid
@@ -224,6 +225,7 @@ pub fn read_paged(&mut self, page: u16, regnum: u16) -> Result<u16> {
     }
 
     /// Resolves the advertisements into PHY settings.
+    #[inline]
     pub fn resolve_aneg_linkmode(&mut self) {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -232,6 +234,7 @@ pub fn resolve_aneg_linkmode(&mut self) {
     }
 
     /// Executes software reset the PHY via `BMCR_RESET` bit.
+    #[inline]
     pub fn genphy_soft_reset(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -240,6 +243,7 @@ pub fn genphy_soft_reset(&mut self) -> Result {
     }
 
     /// Initializes the PHY.
+    #[inline]
     pub fn init_hw(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -248,6 +252,7 @@ pub fn init_hw(&mut self) -> Result {
     }
 
     /// Starts auto-negotiation.
+    #[inline]
     pub fn start_aneg(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -256,6 +261,7 @@ pub fn start_aneg(&mut self) -> Result {
     }
 
     /// Resumes the PHY via `BMCR_PDOWN` bit.
+    #[inline]
     pub fn genphy_resume(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -264,6 +270,7 @@ pub fn genphy_resume(&mut self) -> Result {
     }
 
     /// Suspends the PHY via `BMCR_PDOWN` bit.
+    #[inline]
     pub fn genphy_suspend(&self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`. The C
@@ -277,6 +284,7 @@ pub fn genphy_read_status<R: reg::Register>(&mut self) -> Result<u16> {
     }
 
     /// Updates the link status.
+    #[inline]
     pub fn genphy_update_link(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -285,6 +293,7 @@ pub fn genphy_update_link(&mut self) -> Result {
     }
 
     /// Reads link partner ability.
+    #[inline]
     pub fn genphy_read_lpa(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -293,6 +302,7 @@ pub fn genphy_read_lpa(&mut self) -> Result {
     }
 
     /// Reads PHY abilities.
+    #[inline]
     pub fn genphy_read_abilities(&mut self) -> Result {
         let phydev = self.0.get();
         // SAFETY: `phydev` is pointing to a valid object by the type invariant of `Self`.
@@ -695,6 +705,7 @@ pub fn register(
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

