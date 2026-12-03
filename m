Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318394;
	b=wesbMpB//DIAQWzef9tidetvdlfUPe3L856uZPy/sH4DUSGathrJ72L5wYRmxuiH5kVV
	 R9gE/vPFaoiCp5LuwENAVPVgDHtZqc6gTfKl7hukNIPj1oUHdoJ7NXRK93LHOoJcV9HFa
	 rhn5zdGiCPi5L3zlno4BTXKfZbztVLkELhNSwOuqwtg+OaQlOS7OBfRLhAVw+aFQ2Bh6v
	 0JBHpPubftOhcX+HCFHqF/ipN49ik2pQfNocZkMvSgCvuJVvqrkW6IpnlFwBK6pbuxuzq
	 Rnqt4hzqu62X3T49CZenekfQxaMAPF4vPkQ3RMywQv200/tPQm3xbtzzpUXKOSir54Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318394;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HQzp+jWVtypXgtr7M97hU8LEPXW3UMVUwZdetkbiNII=;
	b=a//45h/NysMLg/1X/XgUGHIF81OD+r2pxlnWslkaQ8CEVsryjaHWzPH2gt5TIrirvlcA
	 wuy/zJ8puE432pGZ75yoaEbeHI97e2WKFL/gTTBOv+FTZOWInE8MnUWmbW0xaRKNbYOHP
	 m0zfnMRw/HL6RXCG+E6O1Yuw5+xKIi0NR4Mp7yjCtEPZjwKpQ4OtnsLB3MHv0Ax7RTzZ9
	 /RLq0+xn+OVjVxfbl81g0okEDs49JNeqyThriTiLuvimHdWlQlWRRYDE5jrN3UW4Zbz2X
	 r498LRG92SypqGT7qlc3bJFcuxKvt56XFS04I+/a2GCMNoNYeTf45XmyCUXJodv9s4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=V+k+6GrB;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203FF606A322;
	Thu,  3 Dec 2026 17:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=V+k+6GrB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=HQzp+jWVtypXgtr7M97hU8LEPXW3UMVUwZdetkbiNII=; t=1796318393; x=1797527993; 
	b=V+k+6GrBH8yE3kgdrKpHxmNHO962mol6yN/7mJB7jfGhRxrIrJbZRQ+tTL/TdjlldyCuF8BP+dR
	2PPujn8reNtxF8B5KlKVmIi5mCA8ZIfBLSLrmWnPsgClLnNK6UEavm+h3xshbepmaZWA7Fl6dAfqt
	sSYuK/VOHOTzRC/qbssvpdEOtvIaLxvwKZHiML0xdzYK2+T50NUGNWov8j3MnrbRD/b/wMuL3vBqA
	k3HXaa6FpArDGnE0swyodi2ZiIAkSM5qwE5cLT0SDtwAEBXA0esG9N4lb4OCV8PVvHd2KTAUmQsYz
	D6+vlPyqrIIHuOPrT5dklx4gpLMEjVxPnBig==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xZATG-0000000CFQD-1fKS;
	Thu, 03 Dec 2026 18:19:51 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: netdev@vger.kernel.org
Cc: linux-wireless@vger.kernel.org
Subject: [GIT PULL] wireless-2026-12-03
Date: Thu,  3 Dec 2026 09:17:19 -0800
Message-ID: <20261203171941.48777-7-johannes@sipsolutions.net>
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

Some fixes for now. I may have more but they may have to
wait since I'm not at home for a while.

Please pull and let us know if there's any problem.

Thanks,
johannes



The following changes since commit dcf495789037ab78d8ddf5844239cf85d92ac5f1:

  Merge tag 'wireless-2026-11-19' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless (2026-11-19 14:03:17 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless.git tags/wireless-2026-12-03

for you to fetch changes up to 2dcd468aff400f859d8e520e41814e7fd35e35aa:

  Merge tag 'nxpwifi-fixes-2026-12-02' of https://github.com/nxp-upstream/nxpwifi-next (2026-12-02 10:55:58 -0800)

----------------------------------------------------------------
More fixes:
 - nxpwifi: various LLM-driven corner-case fixes
 - brcmfmac: similar validation fixes
 - mac80211:
   - monitor mode fixe
   - AP_VLAN fixes
   - parsing fixes
   - various error path fixes
 - cfg80211:
   - fixes in scan list handling
   - avoid over-read on runt A-MSDU

----------------------------------------------------------------
Aaradhana Sahu (2):
      wifi: mac80211: Handle AP_VLAN in station link changes
      wifi: mac80211: fix MLO sband lookup in sta_set_rate_info_tx()

Eduard Zateev (1):
      wifi: mac80211: use owner vif for AP VLAN station TXQs

Elkin Cruz (1):
      wifi: nxpwifi: fix UAF after skb_realloc_headroom() in bridged RX

Felix Fietkau (4):
      wifi: mac80211: keep the monitor chanreq empty without a channel
      wifi: mac80211: release monitor channels on suspend
      wifi: mac80211: remove real monitors from the driver on suspend
      wifi: mac80211: reject a monitor channel without a running interface

Ian Rogers (2):
      wifi: mac80211: Return 0 from ieee80211_reconfig_nan_offload_de()
      wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in driver

Jaeyeong Lee (1):
      wifi: cfg80211: initialize BSS nodes after failed rehash

Johannes Berg (2):
      Merge tag 'nxpwifi-fixes-2026-11-19' of https://github.com/nxp-upstream/nxpwifi-next
      Merge tag 'nxpwifi-fixes-2026-12-02' of https://github.com/nxp-upstream/nxpwifi-next

Kyuwon Cho (2):
      wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
      wifi: mac80211: clear the MBSSID options when starting an AP fails

Luo Yifan (1):
      wifi: nxpwifi: validate TID in ADDBA and DELBA command responses

Paulneja (1):
      wifi: nxpwifi: bound the pairwise-cipher OUI walk to the IE length

Shirong Zhao (1):
      wifi: brcmfmac: drop glom superframe on header parse failure

Tristan Madani (3):
      wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary
      wifi: nxpwifi: validate ext_scan buf_size against event buffer length
      wifi: nxpwifi: validate command response size against buffer length

Viktor Korsnes (2):
      wifi: nxpwifi: fix hex parsing in nxpwifi_parse_cal_cfg()
      wifi: nxpwifi: add missing header to HOST_CMD_CFG_DATA

Vishal Gupta (1):
      wifi: nxpwifi: fix race on scan_processing in nxpwifi_scan_networks()

Vitor Soares (1):
      wifi: brcmfmac: skip bus_reset cancel when the work was never initialized

Xiang Mei (2):
      wifi: nl80211: reject ADD_LINK for an already valid link ID
      wifi: cfg80211: don't parse the SNAP header of a too-short A-MSDU subframe

YuanZhe Liu (1):
      wifi: mac80211: handle failure to re-add interface on address change

Zhao Li (5):
      wifi: nxpwifi: cancel channel switch work on teardown
      wifi: nxpwifi: stop AP TX after preparing channel switch
      wifi: nxpwifi: own beacon data used by channel switch work
      wifi: nxpwifi: stop AP when delayed channel switch fails
      wifi: mac80211: parse wrapper TPE elements without an extension offset

guohongyu (1):
      wifi: nxpwifi: validate tid in the RX reorder-table lookup

 .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c  |  3 +
 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |  2 +-
 .../wireless/broadcom/brcm80211/brcmfmac/sdio.c    | 11 ++++
 drivers/net/wireless/nxp/nxpwifi/11h.c             | 23 +++++--
 drivers/net/wireless/nxp/nxpwifi/11n.c             | 16 +++++
 drivers/net/wireless/nxp/nxpwifi/11n_rxreorder.c   | 11 ++++
 drivers/net/wireless/nxp/nxpwifi/cfg80211.c        | 72 +++++++++++++++++++---
 drivers/net/wireless/nxp/nxpwifi/cmdevt.c          | 14 +++++
 drivers/net/wireless/nxp/nxpwifi/fw.h              | 10 +++
 drivers/net/wireless/nxp/nxpwifi/main.h            |  2 +-
 drivers/net/wireless/nxp/nxpwifi/scan.c            | 44 ++++++++++---
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c         | 37 +++++++----
 drivers/net/wireless/nxp/nxpwifi/uap_txrx.c        | 13 ++--
 net/mac80211/cfg.c                                 | 29 ++++++---
 net/mac80211/driver-ops.c                          |  1 +
 net/mac80211/driver-ops.h                          |  2 +-
 net/mac80211/iface.c                               | 42 +++++++++++--
 net/mac80211/mesh_hwmp.c                           |  3 +-
 net/mac80211/parse.c                               |  4 +-
 net/mac80211/pm.c                                  |  6 +-
 net/mac80211/sta_info.c                            | 10 +--
 net/mac80211/sta_info.h                            |  6 +-
 net/mac80211/tx.c                                  |  7 +++
 net/mac80211/util.c                                | 28 ++++++++-
 net/wireless/nl80211.c                             |  3 +
 net/wireless/scan.c                                | 14 ++++-
 net/wireless/util.c                                |  4 +-
 27 files changed, 350 insertions(+), 67 deletions(-)
