Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639606;
	b=g8rSdSWKaVPRGp755PVgCaar4hzrJE7d1cQU4MmdIemgQ6IQP2uF7PUprwWleJbRBI1B
	 tm6r8PtjtVecbjx773QTz5JwbogmzFu4n0h1EBXiE3EulQafkuogYffvfPe6WaYN0Un3O
	 +gHuBWmPmE0DeVPxqw2OU2L2cqOghR4mPsoix/uMcKAeKfcBUvM/sZfbyxD5FkVtkWXNf
	 gVCVUiYeW38POXJc3usTC76SuvD48DsPxwInPpkWwkzAKNqEX0dDfwK2fR/ylSm13mI5y
	 9P89wn1KPSPvAEQaLpzZ++P2FgPP/6VuYbXmhXJEoy3ugjBSJ9aFyjDnFRHUwce6puw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639606;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9LGnQThKD6HZZhFrapnDHksyrR/O4DnzI4vVSFoBimE=;
	b=ZRNr3BVbGOiGf/Xgd0USDYP9Vvr80PwuLyqQPMCFkpNFIU+h/25tJ090OieNPp4OD9bs
	 ZrhsKuC457D4b6YhV/xPFPZSpelq6OqsrN3pc5QDqLW8j2kLhPhcUO001z1Cpg5bYm2th
	 fCcWb2mmU4oiAA7x0jJ50ZdjqGzZbcojSTHuGsLqQP4lNv6qlrKo0YErTgeF5ksSp4LJf
	 yx4fdjabxGziTP7ZCw5tm7F6YXRU66Q5X1N6tNnkkWbteosqdJXzkLl5GPxFC4CjuM9NF
	 hK/w2LR2FBU2jfXpEMTxPuXOSXwZHckqcuI2mHxb0ACQFQOVNCBv/2fWu7UjVQAayvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=mnCjRJbY;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733B0606A31F;
	Wed, 30 Dec 2026 14:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=mnCjRJbY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=9LGnQThKD6HZZhFrapnDHksyrR/O4DnzI4vVSFoBimE=; t=1798639605; x=1799849205; 
	b=mnCjRJbYuH5vkdAoEiTHiqRtchl3p1CzOBGgClglqPe+vTPOoP5Jt+MAb+zuDsalP7DUKQPx94+
	+wghmkKBQDZajTgo2OIiZRyTjs50qFxMXgRHQgw0Q/3x5MNDRZV04V8KC5Hz/8ku4GP6jIFB48OR7
	ekZhpTr8hzaBBUYLIGw9LPFigAKIe+TPTQjyzozMi/HiWMEh1mjD6ptKbUaxHgmEhAW/WynwNoM9R
	KkrTj3uXFRwqOV1AgarmJIQSUJ2VaP9aWGhaOElupajRTrgqpTsbF4rlB+kLAQT2jxBMHQSMqr2MH
	QHSN2ktlZwR+/sZgRT0FWrJxJ7RbjNO/+POQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiuKA-00000001LTs-3Esn;
	Wed, 30 Dec 2026 15:06:43 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: netdev@vger.kernel.org
Cc: linux-wireless@vger.kernel.org
Subject: [GIT PULL] wireless-2026-12-30
Date: Wed, 30 Dec 2026 15:06:06 +0100
Message-ID: <20261230140638.1000157-3-johannes@sipsolutions.net>
X-Mailer: git-send-email 2.56.1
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

Couple of fixes before I go into hiding for a while
over New Years. Some seem fairly important, but wifi
is always a local thing, luckily.

Please pull and let us know if there's any problem.

Thanks,
johannes



The following changes since commit 52ea7895c537e60cb3b6e15831ab729d3f9fac2e:

  Merge tag 'bpf-next-7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next (2026-12-22 08:36:02 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless.git tags/wireless-2026-12-30

for you to fetch changes up to 8a4df7805a923c5064cfbd342a3a37816f262368:

  wifi: mac80211: free add_links_data when ML reconf rejects all links (2026-12-28 21:26:19 +0100)

----------------------------------------------------------------
Couple of fixes:
 - various driver issues (mwifiex, cw1200, rt2x00, b43)
 - cfg80211/mac80211
   - tracing regression NULL ptr deref
   - RCU async regression fix for beacons
   - various small issues that could potentially
     be hit over the air (mostly with malicious APs)

----------------------------------------------------------------
Alessandro Ferrara (1):
      wifi: cfg80211: allow IGTK key indexes on mesh points

Alessandro Petrozzelli (1):
      wifi: rt2x00: rt2800lib: fallback to default RF config when EEPROM_NIC_CONF0 is 0x0000

Anh Nguyen Hoang (1):
      wifi: mwifiex: Fix skb leak for intra-BSS A-MSDU subframes in AP mode

Antoine Pichot (2):
      wifi: mwifiex: pcie: stop the card work before tearing down the adapter
      wifi: mwifiex: pcie: skip the card work once the adapter is gone

Devin Wittmayer (1):
      wifi: cfg80211: keep the user's setting when another hint times out

Florian Maurer (1):
      wifi: mac80211: mesh: tear down BA sessions when the peer link goes down

Georgi Valkov (3):
      wifi: mwifiex: sdio: fix NULL dereference and deadlock in mwifiex_sdio_work()
      wifi: mwifiex: stop cmd timer before cleaning up the interface
      wifi: mwifiex: sdio: add extra delay for firmware ready on SD8887

Ho Jie Feng (1):
      wifi: rt2x00: upload beacon before starting the beacon queue

Jaeyeong Lee (1):
      wifi: mwifiex: wait for rgpower host command responses

Johannes Berg (2):
      wifi: cfg80211: don't add to the list of an unlinked transmitting BSS
      wifi: cfg80211: don't treat nontransmitted BSSID profiles as mesh

Kyuwon Cho (1):
      wifi: mac80211: wait for beacon users before releasing the AP channel

Maoyi Xie (1):
      wifi: mac80211: don't pass monitor-only frames to the RX handlers

Peter Chiu (1):
      wifi: mac80211: use sta.mlo when selecting ADDBA buffer size

Rosen Penev (1):
      wifi: b43: encrypt robust management frames in software

Sasha Levin (1):
      wifi: cw1200: fix conf_mutex self-deadlock on a failed join

Taiqi Ding (1):
      wifi: cfg80211: handle NULL netdev in NETDEV_ASSIGN tracepoint

Yangxi Xiang (1):
      wifi: cw1200: avoid sleeping cancel_work_sync() under bss_loss_lock

Zizhen Liu (1):
      wifi: mac80211: unshare cloned skb before writing mesh header in fast xmit

Zong Cao (2):
      wifi: mac80211: set link BSS for dormant links on association
      wifi: mac80211: free add_links_data when ML reconf rejects all links

 drivers/net/wireless/broadcom/b43/main.c        |  6 +++
 drivers/net/wireless/marvell/mwifiex/main.c     |  9 ++++-
 drivers/net/wireless/marvell/mwifiex/pcie.c     | 36 ++++++++++++++---
 drivers/net/wireless/marvell/mwifiex/sdio.c     | 52 ++++++++++++++++++++++---
 drivers/net/wireless/marvell/mwifiex/sta_cmd.c  |  2 +-
 drivers/net/wireless/marvell/mwifiex/uap_txrx.c |  4 +-
 drivers/net/wireless/ralink/rt2x00/rt2800lib.c  |  2 +-
 drivers/net/wireless/ralink/rt2x00/rt2x00mac.c  | 10 +++--
 drivers/net/wireless/st/cw1200/sta.c            | 28 +++++++------
 net/mac80211/agg-tx.c                           |  2 +-
 net/mac80211/cfg.c                              |  6 ++-
 net/mac80211/mesh.c                             |  5 +++
 net/mac80211/mesh_plink.c                       |  8 ++++
 net/mac80211/mlme.c                             |  9 ++---
 net/mac80211/rx.c                               |  5 +++
 net/wireless/reg.c                              |  6 ++-
 net/wireless/scan.c                             |  9 +++++
 net/wireless/trace.h                            | 13 +++++--
 net/wireless/util.c                             |  7 +++-
 19 files changed, 173 insertions(+), 46 deletions(-)
