Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601199;
	b=GfSlf3kov6s4p38vJ6XXbM0QBuyfx05KGHRFv7OZlG+tFX3dwBCeUEGkIiTMvsGyMVoK
	 B6AjtiNBVV+sXwB6OOl+mlWa5+otMHTfslUTKk45rvbOG+P3UZNy/1vmBMitC+iHt8Nyf
	 oUNYUshwlDrWmQz+smgNUd3bCLUHeVimZ0SfKtTiUjA+h6BeDOF/lNsZl1w1aCEKTeYIR
	 d56n2EpD76ZtUuueeK83q9E/LFWEs5DeyxMaO/KqTwCFTzGCdhXVjcNDkCQ0l0chkinIo
	 XhPkVjiGjqF7q/QKrssmCcOZDEo1AK4YIs0GzSKRBZwW/h83I0iJnHI/iBBs4Dch/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=sT9ufp+luUpzlnjGdpsBpxc5fkEKfkwHuj8E/ib85aM=;
	b=l2ePj4hMEsFgZ+SEqgwbA/LiBvR6vuhyy1bbot5XQ06Gd0Q/NfOtcD3tmgUbRO4lWus4
	 Fwu39qINc2ZYuJm8ScdjFoRiHwJLJLtx0a1BH3rDWDsQh80didJiBzkyOynPqacW4oAy3
	 xvSM6aN+4F+b0xiYKmWnxvjnBOn7PaNGPb7syj5druUFpBqd5onu3bjhMddYdBsVuRIWt
	 HqkhYLKpAo1y96E0Byo7kagYfjzEUnZDMnaxGORox9HX5dBHPV8H2E5kT2rPxEcYeV8Sc
	 +xvhjsLLRpaLIZIFCq7UUOPSV80NESQV6RDq+vqe8v09/B0FCcgNsKRRXFOEEXQe8Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIftMCBA;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FBB606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FBB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIftMCBA
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2073004b3a.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601198; x=1797205998; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sT9ufp+luUpzlnjGdpsBpxc5fkEKfkwHuj8E/ib85aM=;
        b=tIftMCBA1TudwVEzhmyhtDEYp59Hh9edSo2BUG3eYyBwt2CBm4RngKxbXtZZEEOsym
         wJRHcrgqxAzN/f5XzXeCkE3DHMNBRIYvwZNRWT/QStHGaZg2dgj55hqRXph9eTYMtzWn
         cFrCaYWyEiyvNbSJPoT9w4F9RrQoATMbDtM8pHRjEsEZQJcqrtK/okfGUXkyUVuQ7Pv7
         zvMMO9oQVkJoicFpECIzsyDixOrxyy2Z49ZbaNe9X1Vf4c8qSJBqQh0rFh1brIy2bFIW
         kI2zThipZfW6enItgsiYbSfEnGYfE01oQti0gViu4Nsjm5/QDg3/CMLvHNEM2EyQ8S4+
         HVfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601198; x=1797205998;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sT9ufp+luUpzlnjGdpsBpxc5fkEKfkwHuj8E/ib85aM=;
        b=c41YSMkwmCj50aS6kW1vtEyIlPK8noPGBdHI0BlJik7T/Irgl/LmQmZdJPyo9yjbxU
         7ahR0sA9y3nrpL5wM1Jj5+6aNRgqRTunDp4jXM6uivRJfcfC1TYQVVnyKvGrH212qhVM
         k9808bm8aQmDfalpiimC2eRM+U7Zg4RTgyAlLyLrkwtRpVyjfRxiZknXsVplHwEJOPZk
         rqBXyEjjfoGeYrh9K7t2bYS2dLSAbSxqGrYErnnVb2rmwmmLOGrh9iUl4eD7h8K22Y4K
         lsglrEWct4R9uK4VGRlb87WdqvmM2EJRkuN1Qgfr11sYwVqbgzpFpCHZHMuLB14zLo1h
         qKAA==
X-Gm-Message-State: APuU4Z/qNMPPkqkWrgUz1ddNZEwOH+t91zryCXtIhuInY7WRnPWO1lKP
	4tz5O4RpPsvyyvV1di+OjNIr9iqq3Fw3xxDwVulYxoyljDwG5WH9BMA/
X-Gm-Gg: AZFdTZddtOgkR7MwDkB/m4zvKWR31Gp6K64X+0Pt07L0P8E5BHW3ZZNSTEleHsACxCM
	j83P5Fg2mL1cgk4lg1oo5mkOBzSmcGmt6d7rfy8Yz/DFhgb7Ycc9xTUhUTpZPDYMTIeWRnozyvU
	H6htqP8qG930vT7YYqNrDyTclE/XvYO71J3NiY1u6lgQH5HP+4BvTAkFZhmf3q1a65wJkYpbQlB
	20c6VurFnxya+xrQ/cJYyybrhpv4/glylQNuqKsNTfh/UBtu2o2Pi2HrS7BNEe0tKok1umWFjNK
	cPPXdnIp7VxpTQakEFu41c4hxP2lIapQod5CUJ5ZA0MYKJaV3IRKQ+pKh2/ZZuLkHh3AaLeUOF6
	jC3woG50pXdsvhZVlCKA5x8q8wqo5/Ed+FpCLEtvdpS5M8PkHdiI4guj8JMh98O5DTlxlcaXzY0
	+RoeN44hfFyNTyWJeollIjkjEhNKQTcz0NLo/JOk2RVWqGqEQdYjxqLlGS+7/vBsMiuvvNCbrxI
	t/l145QJMnNi16QEyFcFXyFZwLtxU5IJ9z/J29XdjEHViuuu4Egi9sIhhlep//z3y9SacwZFJVH
	zMkQVz6TI8IhiJa1dXL549D4xI2sCeeELPdtrKDMnPUa8MxWo6XbL9N6arITyzfakyZSKih0pxu
	mLOzm716EiOpSrmynAlcV8+X9eNxfBHKHYLpt4ngKJtBWRyp5pRI+79AYrsW4syrNcT5BtVHqsM
	d+j4kkVsguCmY=
X-Received: by 2002:a05:6a00:2ea5:b0:8e0:d2ac:6ed1 with SMTP id d2e1a72fcca58-8e0d2ac7518mr3001742b3a.19.1796601197851;
        Sun, 06 Dec 2026 15:53:17 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm4727576b3a.9.2026.12.06.15.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:53:17 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Subject: [PATCH net-next v5 0/2] rust: net: phy: pass &Device to callbacks
 without exclusive access
Date: Mon, 07 Dec 2026 08:52:56 +0900
Message-Id: <20261207-exp-phy-rs-maybelocked-v5-0-d4aca7b67e1f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFj1FWsC/4XPyY7CMAwG4FdBOZNR9hJOvAfikMWlGeiipFStU
 N990s6lg1TN0bL/z/YbJYgBEjof3ijCEFJom1zI4wG5yjR3wMHnGjHCFKWUYBg73FUTjgnXZrL
 wbN0DPPbeSa01h9IalMNdhDKMK3xFDfS4gbFHt99OetlvcP3iLrNVSH0bp/WGga6J/9YNFBPMC
 ePOaSIl6Mu9NuH55dp6XTKwLSN2GZYZqo3wXsmTVfaT4Vum2GV4ZgTQEzcFV8oUn4zYMEztMmK
 5RpXaUGKtLP48Nc/zDzLPvSOtAQAA
X-Change-ID: 20261110-exp-phy-rs-maybelocked-ddc59993efba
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

The Rust PHY abstraction gives every driver callback a `&mut Device` and
says that PHYLIB holds `phy_device->lock`, but phy_suspend() calls
`suspend` without it, also right after the state machine drops the
lock, and read_mmd and write_mmd run with the MDIO bus lock held
instead. This was found while auditing the SAFETY comments of Rust
abstractions against their C callers, and confirmed with Clang's
context analysis [1].

As FUJITA suggested on v3, the series uses `&Device` and `&mut Device`
for this instead of new context types. Patch 1 makes `&mut Device` mean
exclusive access to the state that `phy_device->lock` protects, fits the
method receivers to that, and documents when the `&mut Device` callbacks
run without the lock. Patch 2 passes a `&Device` to suspend, read_mmd
and write_mmd. The generated code of ax88796b_rust and qt2025 does not
change.

The audit, the patches and their changelogs were done with an AI coding
assistant (Claude Code, Claude Opus 5.5) and reviewed line by line by
me. Compile-tested only.

[1] https://docs.kernel.org/dev-tools/context-analysis.html

---
Changes in v5:
- Add that `phy_device->drv` points to a valid `phy_driver` to the
  `&mut Device` invariant, the from_raw_mut() safety requirements and
  the SAFETY comments of its callers, and refer to it from read_paged()
  (FUJITA)
  https://lore.kernel.org/r/20261130.184633.1152374256389299845.tomo@flapping.org
- Say that `Device` methods taking the MDIO bus lock deadlock in
  `read_mmd` and `write_mmd`, instead of naming read() and write()
  (FUJITA, netdev AI review)
  https://lore.kernel.org/r/20261130.185431.878720321458571811.tomo@flapping.org
- Link to v4: https://lore.kernel.org/r/20261126-exp-phy-rs-maybelocked-v4-0-16f9a10bb579@gmail.com

Changes in v4:
- Use `&Device` and `&mut Device` instead of the `Locked` and
  `MaybeLocked` context types (FUJITA)
- Keep `read_mmd`, `write_mmd` and `match_phy_device`. Pass `&Device` to
  `read_mmd` and `write_mmd`, and document that read() and write()
  deadlock there (FUJITA)
- Make read(), write() and genphy_suspend() take `&self`.
  `match_phy_device` can access registers as C implementations do,
  while read_paged() stays `&mut self`
- Make the getters of the state that `phy_device->lock` protects take
  `&mut self`
- Name the fields that `phy_device->lock` protects in the `Device`
  documentation
- Say that the phy_mii_ioctl() path is outside the guarantee (Andrew,
  FUJITA)
- Link to v3: https://lore.kernel.org/r/20261117-exp-phy-rs-maybelocked-v3-0-4e183a7366a7@gmail.com

Changes in v3:
- Give `suspend` the `MaybeLocked` context, and make `genphy_suspend()`
  available in both contexts (netdev AI review)
- Move `soft_reset` and `genphy_soft_reset()` back to `Locked`, since
  `genphy_soft_reset()` in `MaybeLocked` could race with lock holders
  in `suspend`, and document phy_mii_ioctl() as an existing PHYLIB race
  instead (netdev AI review)
- Drop `match_phy_device` as well (netdev AI review)
- Fix the `get_features`, `soft_reset`, `read_status` and `resume`
  SAFETY comments, and name the context at each `from_raw()` call
- List the exceptions in the `Locked` documentation, including MAC
  drivers that call phy_init_hw() or phy_read_status() directly
- Link to v2: https://lore.kernel.org/r/20261115-exp-phy-rs-maybelocked-v2-0-8fa7897a0352@gmail.com

Changes in v2:
- Keep `&mut self` on the moved methods, so that `match_phy_device` does
  not gain register access (netdev AI review)
- Give only `soft_reset` the `MaybeLocked` context
- Drop `read_mmd` and `write_mmd` instead of leaving them `Locked`
- Document how PHYLIB calls the `Locked` callbacks, and fix the
  `from_raw()`, `phy_id()` and `genphy_soft_reset()` SAFETY comments
- Link to v1: https://lore.kernel.org/r/20261110-exp-phy-rs-maybelocked-v1-0-3023cc9055e9@gmail.com

---
SeungJong Ha (2):
      rust: net: phy: take &self in methods that do not need phy_device->lock
      rust: net: phy: pass &Device to suspend, read_mmd and write_mmd

 drivers/net/phy/ax88796b_rust.rs |   4 +-
 rust/kernel/net/phy.rs           | 175 ++++++++++++++++++++++-----------------
 rust/kernel/net/phy/reg.rs       |  12 +--
 3 files changed, 108 insertions(+), 83 deletions(-)
---
base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
change-id: 20261110-exp-phy-rs-maybelocked-ddc59993efba

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

