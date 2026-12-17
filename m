Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533021;
	b=uXZpXjHz/PKDctX8KxDccwanwHmdVDM1uBRo+eloFs5gsAIPhrsKUmgwfCXjOHupMNti
	 dcXD5k6gCnq6nURUem3cOWMWQnXHQvMv3Rie1gkhMabBm/QQfOfIx9a1lH9Ma/wjdrSdd
	 IFeb+Sw9GgsBxmfrLJM6L3ombOurrhmvGARvgeliXhQgvJVy4I+SdZ4tdFjcguG+lbZi1
	 cPEps9g5CfPhGPojTsWIhvlgH9lc3I13ikibNo32Zm4FuaoMwNo8t6F8yBoGIN2aiFQmk
	 sudRDnYu87CaYVfDmIiQvp2pxjdlG8KD5+kzhoyt/1RgzxxDbGFwneTV4fjuDDVmNCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
	b=jQzpoQ9lAJ/hQjwuihSh6KdboMRRnKTdgdSyZSH8w6WvD1yT8+z0St47EJl4iRAMbm2b
	 FFDZALD4KGZ806eYFnq0gVovY1NXOwYAOk5HuYOFZA1D9uuSYKW3PtGipxgNid0vNvBdA
	 K1oH0479vtpFRX4vC0SOtqwB3rnCDynXMRlyA2by2/YQ9yzCdWqHVFOMKXlcT59nn3ASV
	 4CEs83lFkYi9EnsaDD0RXXFvLWmBnenC6Ak8MSxxp5MNG7p2gyjPHnf1C04mYWqqui2T4
	 +zNK63KXV0j5dvoOKAZ7Q/nGQ18lhWfpLkFRvlKtWr+ASvc0IylaADhsY3+rjm5lu5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=HlEOhdr2;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892AA606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892AA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=HlEOhdr2
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so779172b3a.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533020; x=1798137820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
        b=HlEOhdr2SVwr6hnr7zmcGLbwHKAqqXlBOzdm5udTZv67rsxgdCB+Tb5+7p/l9XjpoS
         1zAiG14ogAhdAFAl7catskou4fHvtkWAoU8NeOdsxtLla2UGO04eifMJzuRK42hI/OT3
         TM5QHC3Qv7uDfUegVaU7AF9csqSHHojXWMLF5I90tujm/PLPMhn0n0xclmOd/n60o3kz
         fD2QSvmjDC5AZmUpbL1fRS/6xjvUCi34eZcf3Kam+kFxvl4Uc81s17YwhnF6wHh/REQx
         9++ZbpsIjUAv2I2Byrihrph+tkmzHoRB4JQWPA3ggKjkt5daG+7O/xXbszYct37etM9h
         RnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533020; x=1798137820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
        b=rAnCWT5k1ze78kwgil8J8w3aWjah6eBtV+Zj7K0jzIF4FBKSYVRXafkFudrb6ZzbyT
         HmeafX4HkgWlVeqXBgwqqouR0KoAokD9W6S4F78N749Gt1lvHG0+76tH78Ud/h4zI4Aa
         Qeak/noj3CLOpWo6oZSGOi2KtRWAFFGDasK7GcChQwuau7HRNHSBx1b6nQjXmeNuWbhC
         i6ooc5XjrjqqnhGYIDyZf6yUPEY+fMNgQgjpxCKGsCRoVwQoT/atDuf8+mIWHg7ehsVE
         OgQQsNFURm968MfjN1lQlJ8AewlIrEiJ6joduQaX+d/9lWJy10zlCa+BPBp7U0blZqN5
         QxKQ==
X-Gm-Message-State: AB4q+uHxhn3aoxg1BcNVaREIbQQS7r3JXfU++ON6GxhqFTEV6wakYHoi
	RbbGgJ2avs36NvfLcpWqYMqTKaC8k/RjiS+XAr8KXpoz4k1vBf7/F+49sW0SAUM7Fbgnp9zuTZh
	tiKUM6mCLDA==
X-Gm-Gg: AZFdTZfytW3EQC+Qq+5GEm4o7LgHtt2DWBcggHqrrWhjcTmi6WZhNWTIk0e9LrVYuh4
	lURY5HkJh16Ec8eove7FgyxVZvWOOD/n2UTbFVe7GudaXL8QA4HWmYGJbrkPXBMU28sFf6TX0fC
	KukKyIe5Gnw2sGoBs5TnDspcjAqSaTrO7AFERKToTuq3eYkZXmdCg/PqwDzgOUb3dkK9JhHxD/j
	4JmHYLA6QyRY6INlFc3PpjX0x1u58mqRjO7JzC4IWROcikO7c4q73ZF7C+FpemXwXW+rs8DmUiA
	RhUSgF06EtbaPFp3gN/eIcGQVWwoUdTuspk1ImWql1CtcOxBycTlybFsQXTb7D3YNEZ8iHe+XKo
	50BvNjzP8EX7z+i4hNhw9mGc4tTo7IdPUZB61tf/BPjIZ6stRUcBBcZ9KV5apELrH0gUbKFRgv5
	Ix4QiI9q9GY8yV5/pJ3Vv/JRhznP8i0dJSK4qJ6W85ouHH3pu3PWZLzL73vrEKYuijyRU4X+7X2
	iSqDydvzaFax6pZpuhU1mOPhGLMIsa6BiMd+qPD/o4zVBF/rIMCYIn5Mqwig5iRwh/q+6JtUcRy
	iGASOjX5+Vji9uoCmJECV3D6hMG8YSnJusNGsHd4sbeL77yTELJpcH/3UOwjlNYtPtxL79FDpXG
	vPBMGsMkghe4=
X-Received: by 2002:a17:90b:1847:b0:3b9:5565:982 with SMTP id 98e67ed59e1d1-3b96fe6826fmr2227714a91.11.1797533019739;
        Thu, 17 Dec 2026 10:43:39 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:39 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Thu, 17 Dec 2026 11:43:17 -0700
Message-ID: <20261217184316.28888-11-gsmecher@t0.technology>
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
can use the same ring on different CPUs. ixgbe has that race too, so I will
send those fixes as a separate series. i40e looks to have it as well, but I
don't have the hardware to test a fix.

The icssg leak (patch 8) is separate from the DMA address bug fixed by David
Carlier's patch. They can be applied in any order:
https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/

AI assisted (Opus 5.5).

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

v1: https://lore.kernel.org/all/20261216185622.5655-1-gsmecher@t0.technology/

Graeme Smecher (9):
  i40e: fix double free when mapping an XDP frame fails
  i40e: free the frame copy when XSK zero-copy XDP_TX fails
  i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
  ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
  igb: free the frame copy when XSK zero-copy XDP_TX fails
  gve: free the frame copy when XSK zero-copy XDP_TX fails
  tsnep: free the frame copy when XSK zero-copy XDP_TX fails
  net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
  ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings

 drivers/net/ethernet/engleder/tsnep_main.c   |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |  4 +
 drivers/net/ethernet/intel/i40e/i40e_txrx.c  | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c   | 71 +++++++++-------
 drivers/net/ethernet/intel/igb/igb_main.c    | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 88 +++++++++++---------
 drivers/net/ethernet/ti/icssg/icssg_common.c |  3 +
 7 files changed, 123 insertions(+), 71 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

