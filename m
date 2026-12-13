Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161179;
	b=Tb39s7Mub1/FGOn04xLudhk9YUf/Jx4++d/j+KLOsWBnULIAHAs0o5kyFEm71iZ1ih4/
	 FvZHfD4jrhAali37qmNMidHeAqqBoD8mSKMc0Rfsb2BlxkTUJ6yrtI67+Sdr+PEzfoUfi
	 nHjuaOlEbyss42A/725Yg6M45V5+WEXm/yKe2Fe3ouwN9OVpeBpQvjggM0aVUxEH8DsBj
	 /MEZvdzcxyRFSMckNZkh0GZq3f+XDOABEfWJ5DWMcMV3auaCJIUfAsFSthj9RtbusIY6y
	 ajdvsJTrBwcedL7/4HsaR2tkO7kGX5hrsXCX2opTPVi8KC9WZi8Z/GhtUjLQtR/4Pzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cLWrRlobzlbwIFmeeAmrVNN2SMrd+FCCgDV5fEfxsBE=;
	b=Wg74Fr3KpcUDd6i6b8Jw232SF8HDhb6AH7gbIEAnX8ZTXgywUE42nA3nOa61XBGOHS8t
	 hR0e5yxMUNlW3CuzPw50S2LlMKRNC/XrT9nMKFuY2XTmfnGIdR5SZ9OS6MFRBetDDjld8
	 IBQGuuNGvwCaD/iZCeY8QjgGkcalFnZAqm6suW57S1TScFOI5RZNSwO1oOC7azHdbHU5F
	 5soOqcl5gmuFXrA+V1IY4hlGkkjmR8xfmQgBeWieAOA7DRStFslBdpyCSUR17EyQ2UJNq
	 0v9lCKXTwZFIS9YWgqi07KtH9Q44yWlaFcoA7q6aECQxfhsJQiqnUTkBYxoZ1gnDSUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GusHw+40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9EB606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GusHw+40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5AB71F00936;
	Sun, 13 Dec 2026 11:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161179;
	bh=cLWrRlobzlbwIFmeeAmrVNN2SMrd+FCCgDV5fEfxsBE=;
	h=From:To:Cc:Subject:Date;
	b=GusHw+40JWYH0ujeFpQ6QmqSx8G8aBZpikcEawQs33NkbjhZniHKSB10O4OMpgYq+
	 PNiW+b+4SPn72MKSgfDxlIf5hKTF2ZJdS7oLlaP1EvDfod+rxDt0Wi42Si+hKb5C7q
	 mgtyJxSgv+xpSGVrMVYoxVAtRScZx9O/WQDOLrLwcHSA2or9TxjC4B6FZQJYmQWmhn
	 NxClTBxzlUEpc8vj+YUxmyjfuHIdUCJCFUyJeMzuGumTcRF+G/BQ0++HUtb9hlJREG
	 UdXuiZuF2ZteGKOFSeWFsP3PcwgxDE98euB4QFVeHJKLs/n12G8qYDFGxsHKgmu5Cx
	 9xIh/y7clGHcA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Arun Iyengar <aiyengar1990@gmail.com>,
	David Laight <david.laight.linux@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net v2 0/2] net: stmmac: Align DMA buffer sizes to 16 bytes
Date: Sun, 13 Dec 2026 19:26:04 +0800
Message-ID: <20261213112607.477267-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Hi,

This is v2 of the two standalone fixes aligning BUF_SIZE_2KiB and
BUF_SIZE_8KiB to 16 bytes so RX buffer sizes fit within their respective
descriptor fields and satisfy the 4/8/16-byte DMA bus-width alignment
requirement across all DWMAC cores.

Patch 1 aligns BUF_SIZE_2KiB to 2032 (2048 - 16), drops the unaligned
2047 workaround in ndesc_init_rx_desc(), removes the broken RBS2
programming in ndesc_rx_set_on_ring() (where RDES3 never has a valid
buffer 2 address for normal descriptors), caps dma_buf_sz to
BUF_SIZE_2KiB for normal descriptors, and keeps ring-mode TX buffer 1
at FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) (2047).

Patch 2 aligns BUF_SIZE_8KiB to 8176 (8192 - 16) (also ensuring
enhanced ring-mode dual-buffer 16 KiB RX stays within BUF_SIZE_16KiB:
2 * 8176 = 16352 <= 16368) and caps dma_buf_sz to BUF_SIZE_8KiB for
enhanced descriptors in chain mode so MTU 8151..8162 does not allocate
unused 16 KiB buffers.

Changes since v1:
- Patch 1: remove broken RBS2 programming in ndesc_rx_set_on_ring() and
  cap dma_buf_sz to BUF_SIZE_2KiB for normal descriptors in
  stmmac_setup_dma_desc() (fixes Sashiko critical finding on ring-mode
  RX DMA to uninitialized RDES3).
- Patch 1: keep norm_set_tx_desc_len_on_ring() at
  FIELD_MAX(TDES1_BUFFER1_SIZE_MASK) (2047) instead of BUF_SIZE_2KiB
  (fixes Sashiko finding on ring-mode TX spilling 2033..2047 B buffers
  into uninitialized TDES3).
- Patch 1: drop inaccurate chain_mode.c/ring_mode.c TX overflow claim
  from the commit message, clarify that ring-mode RX buffer 2 for normal
  descriptors was already broken, and document the 2033..2044 B
  single-descriptor RX trade-off.
- Patch 2: cap dma_buf_sz to BUF_SIZE_8KiB for enhanced descriptors in
  chain mode in stmmac_setup_dma_desc(), note the dual-buffer 16 KiB
  fit (2 * 8176 <= 16368), and document the 8177..8188 B chain-mode RX
  trade-off.
- Tighten commit-message wording on 64/128-bit alignment behavior to
  match the cited DWMAC 3.x manuals directly.
- Drop Maxime's Reviewed-by tags due to the code changes in v2.
- Leave macro naming/style cleanups (per David Laight's comments) for a
  possible follow-up outside these fixes; BUF_SIZE_4KiB (4096) does not
  need to be changed as it is already 16-byte aligned and is an
  intermediate step rather than a descriptor bitfield limit.
- Link to v1: https://lore.kernel.org/r/20261208145335.2357050-1-wens@kernel.org

Further plans:
These two patches remain prerequisites for follow-up net-next work
adding full multi-descriptor RX/TX jumbo frame support (and FIFO
fallback handling) for normal- and enhanced-descriptor cores (including
dwmac-sun8i), along with a few smaller standalone fixes. Note that the
dev->mtu live-reopen fix and James Hilliard's RX checksum capability fix
mentioned in v1 have since been applied. See the v1 cover letter above
for the full background and overlap discussion.

Testing:
- Standalone testing with only these two patches (plus the now-merged
  dev->mtu reopen fix):
  - Rockchip RK3328 (ROCK Pi E, DWMAC1000 v3.50a, ring mode, normal
    descriptors): verified RDES1 = 0x800007f0 (RBS1 = 2032, RBS2 = 0,
    RDES3 = 0) across MTU 2000..2022, byte-exact ring-mode TX across
    2028..2036 B Ethernet frames, clean RX pass up to 2032 B (w/ FCS)
    and clean rx_length drops above 2032 B with zero DMA/IOMMU errors.
  - Allwinner H616 (Orange Pi Zero 2, dwmac-sun8i, chain mode, normal
    descriptors): verified RDES1 = 0x010007f0 (2032 B) at MTU 2022,
    lossless RX up to 2032 B (w/ FCS) with clean rx_length drops above
    2032 B, and byte-exact TX up to dwmac-sun8i's default 2048 B TX
    frame limit (2044 B Ethernet + 4 B FCS).
  - Rockchip RK3566 (Quartz64 Model B, DWMAC4/5): verified RX UDP across
    MTU 1500/2000/2020/6000/8155/9000, TX UDP at MTU 6000/8155, and
    bidirectional 32 MiB SHA-256 TCP at MTU 9000.
- Full-stack testing on additional SoCs (Allwinner H6/H618/T527,
  Rockchip RK3399/RK3568, Amlogic S905D3) and W=1 C=1 compile checks on
  arm and arm64. Enhanced descriptors were compile-tested only.


Thanks
ChenYu


Chen-Yu Tsai (2):
  net: stmmac: align BUF_SIZE_2KiB to 16 bytes within 11-bit descriptor
    field
  net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor
    field

 drivers/net/ethernet/stmicro/stmmac/common.h  |  4 +--
 .../net/ethernet/stmicro/stmmac/descs_com.h   | 12 ++------
 .../net/ethernet/stmicro/stmmac/norm_desc.c   |  4 +--
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 28 +++++++++++++++----
 4 files changed, 28 insertions(+), 20 deletions(-)

-- 
2.53.0

