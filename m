Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625801;
	b=SWy325KGVISqIiyoqi/C4adQ1awS/Qfmx5H7Xp+i77cmnlUWhaV8baEfRHFfjFiCtzuC
	 Sj42DGwDewCiMPOjgAihExi/uds29sjbKr9mTASd0L6ckZWJovfXuzHgxHo0MZFj3ueCd
	 Dol0SZcgR0JP6NvVFw5CpnAeHP5cBC0nyeqQnK3kWqVLVmw5nojbbiG0IX7xIKm0kXYT1
	 LTxeFS0oZM19Wr7kYsVuYkpBoumsEge/LByQFHe10UxyOEQgMjnnHJTy71OxM98Bw4AR0
	 xhd00+PHkyc3EZY71Y2uSBadMA3HoV+F2lho6FFoLmXNB0T3Slf4Y9lAiKAxinmVXiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
	b=KfeyDuRK5XlpBnCWNzfIDuZ6x5XL7ey6sMVu/N5prvTNOdfi6GvQn4jEn1AS7tAhAmwx
	 tW8dDn2k54oup0U/jWbLrMGTOQN4KH9dCe0ZgSXkak5eaObRiI9f8ET42Z56r8HYKEL/2
	 4Nkts5fym70ZpDkKPcq8cZfMLFiW5DRDzPKz//AxfccDOnDUqBIN0noNLMrrlgJ6ybE/l
	 G5SHJjyViYd0IKwT2Q/w67vrl5vHBoI3glKPwsQHA2PBeGZ77asStD8C9zfaWYX5CLRaV
	 zyJed13DCk8rrJrqsoqyxzTRVc1Y5QzRBctadARJliMBgIJD3XswSEYoxhbeXxBbNTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Wq4legHV;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1735B606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1735B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Wq4legHV
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f47a86637fso13221905ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625800; x=1798230600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
        b=Wq4legHVDvMjkavgq5SmL5FANI3YcyKdOxMyqT62CdzVSWc+d1aeSSCrgy2h58f4Eh
         iWpJuy0Xldb7tGWEWQw7T2VWqdqCCB5EqnjvvJQIYpqy4b2LxcMvlwu7OdXT+Lb7TTcB
         tJwlR0le7uvU3pr2yWEQd2ry3ndcIprbqJv9YqyB41jqz7Hd38jD2m2/n6TKR2opcE8w
         guTSjymYWTAzptPs9ooClFauayVjsWiOVV3vesvjCqbKRrRWeM9roIJE49aIUCpVanwh
         zjheaK9gjUiX93HMiw+T8o6Wwkaot4fe4d5zCk7mDp0310VK+tjQ3BGYd3kbwtUlhOJz
         Ml1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625800; x=1798230600;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
        b=D78ouSRHsVYDOy9YD0mHjSN7+j4j5sERHMPW83OGK+1peYhhRHDXAjTbOfO7AzvYCA
         PviBuxsV6BNEQGAMYH0BJUpcKUOcTAzHNlBmrNkGKmRgT5WhZfyv4Klme2YXET6xNFy0
         SjpQkAVeCzQx2xG9mnUldzmAOVPyYBWy83xgMBv4aexK3IFNhyL7XQLJ35HmpQ0MphCh
         t4oAqPTL/DYTrkJQzZzE3HBCHBznPT5HV9MLaPKoj0jbXcBzrd+jOK3d0UcwGntBOfTP
         AyBCRHx3hHI6UCLn/RCMNebN/2zzG1xCHFib+XffSPGzGyMwnTlWxkQdLylVecu6bgeB
         0kJQ==
X-Gm-Message-State: AB4q+uG3wHPJMnFm0ABQvvEHwUldd+A02SJ8OOjc9W6scqGaqi9boJA1
	7FQQiZfQAwKzr1J9LZy30xezzMsmXvkWJ5JT3A9F1tXCBQl2RfvGojM9UKi9AfUHoLQUFpFPjDb
	js63FuXmMqA==
X-Gm-Gg: AZFdTZeeg57LC6EZOntswGSgYtHE5eqS4MZuNIBW9Vo5pL2Cv7rwb98rph2xtICFTMA
	mLgPM+APu+OD3kkd4+W5aUgVo1ExcPfB75b1B6/bYam2xXn1IJEZcZCLOdQAEjbF3EE1OMvn5d5
	2u1xwt59Vd8CBySTvG2ilacOuf2sfPnV4ys4KK0nI3fSz5jjn1fL8OMw0OFUTLCmZNHoS2ixuSf
	+U5EKWGu1kco7zeOE2P5IyZQJgCsxdHnk7EfZqOeMWV2ggNbV+6pN4dkM0DbtVhFuFCPMkNfUWx
	Qj/qQXl6nf/gC/B6zOcyK8LfFN/YM00TymTSTrIT38no9/u4RJrAZcZ7vN+W2jxEteZ1ZfiLp6c
	CwrRNU2FlLBDGerWIPCx/mxFY6SARfyhxub2nFDrLcuDwOt71ob/t7FUdcQV3M/7D6Qfa12hfbf
	O/KQdNHO56k3f3oFpZuoSd7RbRD7xUWVmg1Ow9W0/6ky+0wC6ft/c96nbSKhYRBF5B055oORYvs
	qSB1QHHJc9FIrgrTDKOWKaNnzH7NcikBBr7GOx1QZgaYsOAKfuqb5pMzAe4w//COdjl02JmH8+Z
	ExnSYKLD8TrJYFzD7ay00CP27ta5If3g1Il39GoMUMpr68OKlajNNdDdxqCaKdZ6sMGrd0BbJJs
	ca1ipgoxhcZBt1A==
X-Received: by 2002:a17:903:41c8:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f548a2ed5fmr66789155ad.24.1797625800334;
        Fri, 18 Dec 2026 12:30:00 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:29:59 -0800 (PST)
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
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Fri, 18 Dec 2026 13:29:54 -0700
Message-ID: <20261218202953.3275-11-gsmecher@t0.technology>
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
  net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
  ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings

 drivers/net/ethernet/engleder/tsnep_main.c    |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c  |  4 +
 drivers/net/ethernet/intel/i40e/i40e_txrx.c   | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c    | 71 ++++++++------
 drivers/net/ethernet/intel/igb/igb_main.c     | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 93 +++++++++++--------
 drivers/net/ethernet/ti/icssg/icssg_common.c  |  3 +
 8 files changed, 129 insertions(+), 73 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

