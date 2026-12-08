Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741624;
	b=LsFnGc2BNvKhJBvjZjIExKv1oYWsdWY9tXLZpvto8Nt05omtg54bZegome4/TqrnO16j
	 vEUbfhT0m5e85nv34W8GHnHaakKxgV8ZwtNfKdwYoKggvlg4qvsEXSIw3EkvzmIM6hWQD
	 aq9Ymbc6ZbgyLN0SzjAGbPONXBT04rsDBWnLRgnEjV8Fkm5wnsYmqnE1aeW3LSe9NnMH2
	 fySFx9K3m0qWgBaFfDbGXKMCQJt7Z7QXx0SE1kuK4yABuN0EploQzRFtWYfDlb91hCi5M
	 IKxrAWvftqL2Z15ZqRlDhDzHJDMHk4UhjBCHx/Jgmqo+JKbYn9Agz21eE+WhoRF1hMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N+LYF0LGU0t9lzkrg+K00c/Fv4ow2+UOf5BWF7fKKiA=;
	b=Vw9Lg8gYSRWdN6RMyZ1ccDR9RHIR7r8ayZvG0aYfQp/yAtOajLHxJzpk6wR2OekOEMQj
	 0ZNPEIkPHqAJl0uWw9nD86dCEXJBz9MxOhNTQ0wvt1sQX4vN17KoD6k60cjNn89oSzKJ3
	 EOwo8qqmgTMTaDUWoDZYfXDDgYQUngAHi2nUeHpdDenvmK50KzElKk+YAZt5/vvUMQpCO
	 QIiZowKOwIWYwgAo3dOwrJPHaGFO2RTeR0CiugRUaRNdmGnzPB8yFGcHXFTAWcqCvFLZu
	 3ScTZDJqnUUQe4bhnUBtqrCUtn0sjSt1nsNpHjPeo/RAAFSHqOS/hllmNvTCPSzL3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPQwnj1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D62C606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPQwnj1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BAB41F00A1A;
	Tue,  8 Dec 2026 14:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741623;
	bh=N+LYF0LGU0t9lzkrg+K00c/Fv4ow2+UOf5BWF7fKKiA=;
	h=From:To:Cc:Subject:Date;
	b=YPQwnj1XPN36ZaxRf50pRZ8YmKe0uoANn4GGi4GF4+mhepZDt8a6W/hO1R+1RaWqv
	 TjCmoq4vzAPV2KVBIisG5CrNfahEAdcIKvcT6sKtKTyUQu8rUARLj4TzBYcMW5cbK6
	 S4o+Itvz4azB3mx+r3Y/cqCbS8bB7Z8t2cWafiM393fd8z1OgW7EUIvVOswKMjFovo
	 NPOc9c/m6zX/oyVmnX1gfm+2mNt174gHR7ur2h5C7HpqpgCiZvl5RIp+/S9PtAwzDP
	 eGqcTpEz3xJ/btDMYUPlpKdOUd0vkfpby8IWTFtwKBLOxZIy9P1zfUHNOl9zl/m+DL
	 +UUhTlX3dx+oA==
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
	James Hilliard <james.hilliard1@gmail.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net 0/2] net: stmmac: Align DMA buffer sizes to 16 bytes
Date: Tue,  8 Dec 2026 22:53:32 +0800
Message-ID: <20261208145335.2357050-1-wens@kernel.org>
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

As previously mentioned in my reply [1] to Arun's patches, I thought
that the buffer sizes used for normal descriptors in the stmmac driver
should be fixed.

Arun observed that the DMA engine on dwmac-sun8i hardware only works for
multiples of 4 bytes. That aligns with what I found in various documents
stating that the buffer size should be aligned to the DMA bus width.
Since the DMA bus width is not detectable at runtime, just go with the
largest known bus width at 16 bytes.

Patch 1 aligns BUF_SIZE_2KiB to the largest 16-byte aligned size below
2047, or what the 11-bit size field can represent (2032). Some code
around dealing with 2048 vs 2047 is also removed, as neither value is
correct. After the patch, 2K buffer size values strictly use BUF_SIZE_2KiB,
which also eliminates the unaligned RBS1=2047 programming and the 1-byte
RBS2 spill into an unprogrammed RDES3 in ring mode (recently flagged in
review of Arun's v3 patch [2]).

Patch 2 does the same for BUF_SIZE_8KiB, except here only the macro value
needs to be changed.

The patches were tested on Allwinner H616 (dwmac-sun8i, chain mode, 4 KiB
TX / 16 KiB RX FIFO) and Rockchip RK3328 (dwmac-rk / DWMAC1000 v3.50a,
ring mode, 2 KiB TX / 4 KiB RX FIFO), checking the allocated DMA descriptor
sizes in debugfs for different MTU values. This part was done by hand.
My coding agent did the same checks on Allwinner H6/H618 and Rockchip
RK3399 devices.

These two patches are the standalone fixes prerequisite to proper jumbo
frame support for normal- and enhanced-descriptor cores on net-next.


Further plans:

Rather than capping normal-descriptor MTU to a single RX buffer, the
follow-up series adds full multi-descriptor RX reassembly and unified
multi-descriptor TX buffer splitting in stmmac_xmit(), allows MTUs
larger than small (2-4 KiB) per-queue FIFOs up to JUMBO_LEN (9000) via
per-packet software TX checksum fallback (keeping TX in
store-and-forward mode) and RX cut-through fallback, and enables jumbo
frames on dwmac-sun8i. That series is being prepared for net-next
separately (and will be rebased on top of Lorenzo's XDP RX multi-buff
rework once it lands), alongside a couple of smaller standalone fixes
(updating dev->mtu before reopening on live MTU changes, guarding
against FCS underflow in stmmac_rx_zc(), and fixing dwmac-sun8i DMA
threshold / TX underflow handling).

Along with the follow-up multi-descriptor RX/TX and FIFO fallback
patches, jumbo frames were verified up to 5-descriptor MTU 9000 frames
(including 1-4 byte FCS straddles): on Rockchip RK3328 (ROC-RK3328-CC
<-> ROCK Pi E) across 36-size IPv4 UDP sweeps (up to 9014-byte Ethernet
frames), SHA-256-verified bidirectional IPv4/IPv6 TCP streams (with TX
COE both on and off), and 802.1Q VLAN-100 tagged jumbo frames (up to
9018 bytes); on Rockchip RK3399 (ROC-RK3399-PC) against Allwinner H6
(PINE H64) across 36-size IPv4 UDP sweeps and 64 MiB bidirectional IPv4
TCP streams (up to 9014-byte Ethernet frames); and in earlier Allwinner
H616 (Orange Pi Zero 2, up to 4088-byte wire) and H618 (Orange Pi Zero
3, up to 2028-byte switch limit) tests, with zero RX/TX descriptor
errors or underflows. This part was done by the agent. The test also
hit some odd failure on the H6 and H618, which the agent identified as
TX COE desynchronizing, similar to what the .bugged_jumbo flag mitigates.

I believe this work overlaps or supersedes what Arun and James have been
working on, and also has context overlap with some other patches on the
list, so I want to discuss how to move forward:

- Lorenzo Bianconi's "reject XDP TX frames exceeding descriptor limits"
  [3]: direct context overlap in common.h right below BUF_SIZE_2KiB, and
  stmmac_xdp_max_buf_len() uses BUF_SIZE_2KiB - 1 (which would become
  unaligned 2031 after Patch 1).
- Arun Iyengar's normal-descriptor MTU cap [4] and TX length drop [5]
  patches: overlapped/superseded by this series and the follow-up
  multi-descriptor RX/TX work.
- James Hilliard's "preserve RX checksum capability when offload is
  disabled" [6]: fixes the same rx_coe bug needed by the follow-up RX
  cut-through work (we can build on his patch).
- James Hilliard's dwmac-sun8i rx-all series [7] and Lorenzo's XDP RX
  multi-buff series [8]: context overlap with the follow-up dwmac-sun8i
  and stmmac_rx()/stmmac_rx_zc() patches.

A couple of my boards went unreachable while running the tests, due to
bugs in earlier revisions, or the H6 hardware issue. And I need to
rework my home lab network and remove the router switch sitting in the
center of my network topology that doesn't support jumbo frames. So this
follow-up work might not make it before the merge window.


Please have a look.


Thanks
ChenYu

[1] https://lore.kernel.org/r/CAGb2v664HN=K_rmHo6c8vUruiO=oSx_xyP6+R=W4=mayxGfNCw@mail.gmail.com
[2] https://lore.kernel.org/r/20261207112226.39835-1-pabeni@redhat.com
[3] https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com
[4] https://lore.kernel.org/r/20261128-sun8i-emac-mtu-limit-v3-1-1ddcb25eba45@gmail.com
[5] https://lore.kernel.org/r/20261128-stmmac-ndesc-tx-len-v1-1-69f737224dc0@gmail.com
[6] https://lore.kernel.org/r/20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com
[7] https://lore.kernel.org/r/20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com
[8] https://lore.kernel.org/r/20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com

Chen-Yu Tsai (2):
  net: stmmac: align BUF_SIZE_2KiB to 16 bytes within 11-bit descriptor
    field
  net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor
    field

 drivers/net/ethernet/stmicro/stmmac/common.h    |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/descs_com.h | 10 ++++++----
 drivers/net/ethernet/stmicro/stmmac/norm_desc.c |  2 +-
 3 files changed, 9 insertions(+), 7 deletions(-)

-- 
2.53.0

