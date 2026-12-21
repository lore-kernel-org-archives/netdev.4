Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878386;
	b=3Q0LTSTIqKV6dYTuhKVDPoEJWPI3vb/Z2nobNXxz5jD2VCrU51hFIlLTf8mgUK59ECje
	 1svzYIgDG+uBcufaULqwvAZu1sRG2O+4WlN6QsyNM1bgawE8erbEs2Qm1z1TR6CCKdeQE
	 qv1AY4Lb1ws+zPUwMpvvIXL9T9yojHAYU2LvwYbo05IWrNQ93yR2kMcIbjiPIAdfOzwL2
	 1q9c8v7jEFeMie5wLS9vpIxd3OfSHf/vm6IZXqZulCaBJhEvhYaZP8algYC0cykW5zmNv
	 qJlmPhtvxFU0KBMjIDlWUtzHQqJCDGYJUGhrYgAnsqYCitWOxnQv/2J2oE91BwaTNLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vB2DUKEbfjUF1jj+tQY0LhStBvtSIGEmqctesu6MV3g=;
	b=QdOO+ZWr0oiRuXQLGhFCYIBVEwaVjg2uODuHxanmdF9QqWxFhapBJzSyGSAqzYnAqyTw
	 ovFBoFRVBZmj9TjDFTqlhvuyKH32I/mavr6kUYs4+dyO1VCWtZ93R6Rb0A5l9FO9FOFqw
	 ZzWI03RObGu4XJ5GcUTwPPML6t3znr90JT0xs/lvxgrmI/oJaPjra8j7scRN4bLoJghRG
	 +LiMuzm+PKXphqTwb7p0G9fT8seZkLTq4a1y+I3wkpqJUduWX1B7czZb2ci2RRBVAz30L
	 Aj85bb7bqRxCzWOXtKMtaH3atBGevxBbciP7M/vhh25JmYdnOH0Wt1QXvJ/Y26U3+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NC8u5x8x;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C08606B9AA
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C08606B9AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NC8u5x8x
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e62bd929acso14636b3a.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878384; x=1798483184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vB2DUKEbfjUF1jj+tQY0LhStBvtSIGEmqctesu6MV3g=;
        b=NC8u5x8xkBv0By5S4vImD8TNdyhimy7gqVxiZaX48WgpaBG4nL264v1UhO7rNXyS2B
         73Zdv/rFKkuToLpNe7rsguFkbEG+xdRA/S1Pw6bwXxKCEGLZa9UuI1bDCM2K7JLPPucI
         HzoiH1qcTqI+0k12+glQ+BIvqA9oIZErrHaszjCpR9dVO3d9wdvR6EYyDI+ZESOb8y0t
         euMmre/C0InqWHPkLdeGnDvhkydko2fiZ0h+e7rte88TLqoVpFykMVN3hRRDs0gY6DGv
         2sGF1JK/qgYXvsnw3Zp8P7rfuPAhX1K+n0Yw/fmv5aLAvcWEiCcCYhQDyFoPz+YI3xls
         azDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878384; x=1798483184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vB2DUKEbfjUF1jj+tQY0LhStBvtSIGEmqctesu6MV3g=;
        b=uz/tGKi6L1rm9knB3rlF2gmX4oULGpbJADgEMBOoBmk0m9GYZp+R9Eeve4v+n3h+vC
         sskN9EI8S5AOyMp3JKtQOtLCP4pD1w5I73Si3KGKeSvAPZfo0kVZjn/FrFPMoQhOrdyj
         VwyD+UETCVxAnPTTLrOqSVz2Ak0jFzBcEqgH092KfCeeF96KVEnOsIQScOUbwEIEiGjB
         zKHXRWrsrdmjCy9pdpYRw50Sg2hqTa0pu2jEw/JQ8aigTRrzym/+GlbLXha7+/gkXdmy
         dsvKzINmdOWytLA/PS0ZrZH2M/GrSzQndIYenOZYB/uOkJA7O9q+b+ILG8oS96BNCZZ/
         l9pg==
X-Gm-Message-State: AB4q+uFrSvm99XgssFYxrTpmDzdIum9IwSNmC4UK+c0djl7X/4faBif7
	0YgAiCJaiNYpqK/PCz8mHg0NUuOZIBrJfsTCj4ssgd5vEpg5Qc/2qjPQoEjsd1jc2z2pHWngtgd
	B2HFPK1UD7Q==
X-Gm-Gg: AZFdTZdRPuIGH0pG+3huqtHwtrsN41WL/KJveA4bQz1+MjFC+x7wY1kiGxwWQtyKu5F
	WbtEIKwMVKzMQiVf5dOFAoIVGfHXGQ/KPWbsIpyVHfk481IsLgScnqRZRhz07Gmj2nRYdS/9OcI
	l1r/KzHiFeeKQ+nNcLV7mrhwvFwJ/HZpSAV3Gu0HQquZb5mJrPzkln4rRxQyJVFQGLmdEKRXtKk
	gywOnMOTAvWpmWNkpCqaBBmpY1iNuoaq6JkQR2r/KquPtKybEuQdae+EkkQSmOsTAI85z768vdz
	V+yY4Gzv7h1OCVIQvBUsi4SJmdRbm9y6YxgCDD7QcCdV4vk4Yt/IKxhBimO7jliw3McGgNeLLHC
	u91DamV0u2JsvQSD+cI66Soh7TEttqsUrZf6CGcP9hhPXyu6UX90gIZmQhuJUobwZHBMtE3p6pd
	VojkEfQQz/zV3TEXSI/u78b+9P2/ET+DRnjGBWJPlL46BOfYymdy3kobI4hF8gdXVzAw6EZPJVs
	ni2WOWmHPwWxfNQsPWJqswK1dF5FEXRoLRJlvhcW+yjFAFyf23lmn73IRBbhWtzQBcMATr0de7h
	dJuuuqdO1O1CaPQeRXhy4DLVnwcgAy/oRSw9LFdcY1hRzhXS06XMT2ckIhHDAc9V++E3ecj3rQy
	uVAhhliq3jdd77w==
X-Received: by 2002:a05:6a00:3c95:b0:8e2:5168:2b08 with SMTP id d2e1a72fcca58-8f246089d9cmr6484529b3a.12.1797878384378;
        Mon, 21 Dec 2026 10:39:44 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:43 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Mon, 21 Dec 2026 11:39:28 -0700
Message-ID: <20261221183927.15351-11-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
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

On XDP_TX, xdp_convert_buff_to_frame() copies AF_XDP zero-copy buffs into
new pages. Several drivers leak the copy if it can't be queued (patches 2
and 4-8). Patch 1 fixes a related double free in i40e. Patches 3 and 9
fix the cleanup of XDP frames on Tx rings with an AF_XDP socket.

The ixgbe leak was reproduced on an X520 with unmodified 7.3.4, and is
gone with its patch applied. Patch 9 was tested on an X520. The other
patches are compile-tested only.

ice needs a similar cleanup fix, but also a lock: ndo_xdp_xmit and the NAPI
can use the same ring on different CPUs. I will send the ice fixes as a
separate series. ixgbe has the race too: a socket's Tx can stall when
another CPU redirects to its ring. i40e looks to have it as well.

The icssg leak (patch 8) is separate from the DMA address bug addressed by
David Carlier's pending patch. Both touch emac_run_xdp():
https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/

AI assisted (Opus 5.5).

v4:
 - Patches 6 and 8 (gve, icssg): pass a zero-copy flag to the XDP_TX
   helper instead of inferring it from the memory type (Joshua). gve
   also uses it instead of rx->xsk_pool when conversion fails.
 - Patch 9: publish next_to_clean with release semantics too, so a sender
   on another CPU can't reuse a slot before the cleanup is done with it
   (Sergey). The sender reads it with smp_load_acquire(), through a new
   __ixgbe_desc_unused() helper.
 - Patch 8: use the driver's usual "net: ti: icssg-prueth:" prefix.

v3:
 - Patch 3: fix the kernel-doc of the return value (netdev CI).
 - Patch 9: publish next_to_use with release semantics, so the cleanup
   sees next_to_watch of frames sent from another CPU, and clear
   next_to_watch when a frame is done (Sashiko).
 - Cc Lorenzo, Ankit, Jordan and Philippe, whom I missed in v2.
 - Add Aleksandr's Reviewed-by to patches 1, 2 and 7.

v2:
 - Target net, and Cc the maintainers, whom I missed in v1.
 - Drop the redirect leak fix, as Maciej already posted one (Alexei).
 - Drop the igc leak fix, as Paul Moses already posted one.
 - Split the frag copy out, to be sent after these land (Alexei).
 - Patch 1: new, split out of the i40e leak fix (Sashiko).
 - Patch 8: new, the same leak in icssg.
 - Patch 9: new, the same kind of cleanup bug in ixgbe (also reported by
   Alexei). His ice Rx buffer length bug will be fixed separately.
 - Patch 6 (gve): check the type of the frame, not rx->xsk_pool (Sashiko).

v3: https://lore.kernel.org/all/20261218202953.3275-11-gsmecher@t0.technology/
v2: https://lore.kernel.org/all/20261217184316.28888-11-gsmecher@t0.technology/
v1: https://lore.kernel.org/all/20261216185622.5655-1-gsmecher@t0.technology/

Graeme Smecher (9):
  i40e: fix double free when mapping an XDP frame fails
  i40e: free the frame copy when XSK zero-copy XDP_TX fails
  i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
  ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
  igb: free the frame copy when XSK zero-copy XDP_TX fails
  gve: free the frame copy when XSK zero-copy XDP_TX fails
  tsnep: free the frame copy when XSK zero-copy XDP_TX fails
  net: ti: icssg-prueth: free the frame copy when XSK zero-copy XDP_TX
    fails
  ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings

 drivers/net/ethernet/engleder/tsnep_main.c    |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c  | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_txrx.c   | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c    | 71 ++++++++------
 drivers/net/ethernet/intel/igb/igb_main.c     | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe.h      |  8 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  8 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 96 +++++++++++--------
 drivers/net/ethernet/ti/icssg/icssg_common.c  | 10 +-
 9 files changed, 150 insertions(+), 83 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

