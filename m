Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704085;
	b=egRWakTPa+i8DkWGDNKxT89PSMUjG8oPMdDvaN9crefF22trRuKPy+d9J8yCOTBX0eYo
	 ZZYDVV7Ef9pEYoHNtrPOHw9JtWq6BvAlK8zuuApduBW9rZgCgHXbDDqSGW8Cwc4n0ChDe
	 XSsBRPUPJTGrzqSOV+bpbTwGvtZBGTtr6hAn1G/0NBoPk+DLz0WKztMgl0YHVV2MiYqSx
	 DM1RvyG6/rQ7VcU8j/ysO+81JZ/UKHIS0BlIED8P5edfxEMLxa9rKjcGmAAtaBVDG5qvy
	 MqVd8gGE9T/AmsiRWAYMKJK/62PXjmOUk0wef1EZr0Ea8jGoyjYuH7lIn43hO6Th4PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j494hBaJxZw3hOgvee/oEVn1zJc9tNcIyS+jZewD7vk=;
	b=ajGf61Gm3445Mq+oo0q+X79g81cMyXGqViNF0QEO7WyV2hHejlM2R1CLJXoT8S3IjjNM
	 TL8kTdz+IkTRlQK4Y3C02dvxXuxJ1MQjvXwT/DxAATrEVTYAJdkmrnpQ0eQK1gDl1BIMT
	 ipJS2GeOulHlFaC/qZ3j6C8ql9pEZzyBxPx6rF1B4wlJdlw4FhaIy6WcsVCOM3GltTBY5
	 V7P7n6c0Y8Sa7pofYgaPnNeCoDXzZZL7SPsHA7OrPE/Tjk/yeiqGVoSWEcpRsjCtPPOil
	 jv0fq1gcttxh1vzLQXSFnRQCFZmHxw9w/LBsoMfOibeh+dUIkvmhhpHpQ0racNOhmlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUQq3Qy7;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026D5606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 026D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUQq3Qy7
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so5247363eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704084; x=1798308884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j494hBaJxZw3hOgvee/oEVn1zJc9tNcIyS+jZewD7vk=;
        b=NUQq3Qy7hN4c6P5GU4WtpnzH9+N7r+JgWsh/EHI4jO4dnzksEVN3BR3lyEwSyzuI6u
         wSmPcJvkphLYWpJrnYd1tItWmmXTVG5oEBBx9YeF26S9WInbVs84wf5l5IpuudwTMzV1
         fCSuhxhbdAOjPgKg8OU2QPcBWscZjl6p/lFVSMIwrbotTe/11M650d+Sg8wlSOp0yjS9
         IL5l9mT6IZ8Wkgw00VMelrbRjUsm+l2b35Q85iXII0M6rpCe1nRKwS6bZDxqiU8oY2X0
         p9LtHeq88NaqRss+NzzTz4Iel8S/g68n/VZ9O4hssbIwutIJ6/JQTTD5JylXsXSygMK/
         TO9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704084; x=1798308884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j494hBaJxZw3hOgvee/oEVn1zJc9tNcIyS+jZewD7vk=;
        b=bfIS6gRto+HpbHHp6ZYZIvC+nvdP67TyESsyyc3XaOfVX3tS8IBtf06g1in3QTMws4
         reVlqoHs3LzmFzys58GuiB3UQrRiTbtDhzqxDs45YL/6bD5Sfjt2tWIn0xUgd0UOQJYZ
         tt6qIfZkNOhL4HQiQBtgtJgvxdcEAMBR4vG7Z1WEWd+CT+Qtd/N2i/2mhoHEmhW1FCeD
         bY0gn1F7tl0m5Cr1I7d8rMejykl5sOGRvMxBujYC7YIr8xIvhl74gMTbl/jfkMm+f/26
         PTavwHyTQT416YH/82T8V1xyTowioEbu5KXK8eAtIiDmytcYoBLr10S5dPmRrC7cM0da
         ht+A==
X-Gm-Message-State: AB4q+uEW06uXai/icNVwtGifQeOFWZ/0utGg6jV/JNi+2M2fuMf8Y45f
	Z6f6A5DCPo4I0EdU+trb8K3hickxj8tsLHIMxarUvvp9nGtWnKwE/cUV0aLH2ev6EnU=
X-Gm-Gg: AZFdTZeMnkcGnDMrDr++VW6HzF/HQl6pGMF4npWdn0iS+XQzpYhjQW+6z0E8VFEV9Wx
	dbjiOOkKk7H9gLuTEDYYIMnk+mwC/dEv1yLBgJZobW7j/P1EiPa54yDjYRtswTmMNItVLXbEbUy
	bSsnWjPMbFBQrxzXl5TXBavGywVfqgX4VOUijYuHyYZVXajGmJmluwXbhB93vOX3U1PNoRhKqUb
	EFt5ZHX2cDd6vhgfUFOYkEAGQrKDFTGylGpC4lI6cQ4Bk73EoBB30T/SImc2iol3S02W62XM0Qm
	5ZWBXz5Djx4/FVAPJle1vmiqwiwcRH+jKlGS9cU35xoP2MsFnN1ee4lj5D58iOcphqWiRD4Ws28
	EhXc9pnVqGaT/AzV3oL6dl+OM8hIfaaG8a/S4ngAaFB1hw+jRLfx8/0tTsPawC8e+qS04JfiZad
	At9K3hLWwZHSGOpOQ93f7EwpC+6fRSWSAQitV3BS4FNHfbbWx8FzPXhgbFWOn9mjDKEF+bDrvdL
	PFvvoZOWVkWhDFNmf1z3MOCO9kbqEiFvwJKs8quhriqgyi7d34DEyl/G+ljZ3br5dYwx45UByxf
	hzBKhZrnK7Yc5GEofGtRWj8NsnercgsGKwB8hZg+iNWETEa2sfblGCKpyFQzcpC/lV3ns26bfZu
	p9fS85Q6z6URIoMoHB4vKNYoybJCg9bpeGMb2eLEzj2+szoopDCcdkQ==
X-Received: by 2002:a05:7300:80ce:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-38a9cf900ebmr2959899eec.16.1797704083952;
        Sat, 19 Dec 2026 10:14:43 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.14.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:14:43 -0800 (PST)
From: Jishnav Somisetty <deepspace185@gmail.com>
To: netdev@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	osmocom-net-gprs@lists.osmocom.org
Subject: [RFC net-next v2 0/7] net: check linear skb access and type Bluetooth reads
Date: Sat, 19 Dec 2026 10:14:16 -0800
Message-ID: <20261219181423.3038-1-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A direct pointer at skb->data covers only the linear head. This
series ties reads and pulls of fixed-size records to their types
and checks the linear extent before consuming any bytes.

Changes since v1:
  - Use skb_pull_obj() as suggested by Luiz Augusto von Dentz and
    name the matching non-consuming helper skb_peek_obj().
  - Move the KUnit cases and their registration away from the
    alloc_skb_with_frags_test_tail context. That test was present in
    net-next but absent from the Bluetooth trees used for replay.
    The new placement keeps both tests and all their assertions.

The helpers return read-only pointers and do not copy or linearize.
Callers remain responsible for alignment and variable-length data.
The Bluetooth conversions cover HCI, ISO, RFCOMM and vendor records.
The last patch marks the raw pull result __must_check and updates
the GTP caller that only needs to advance the cursor.

All seven patches applied in order with git am on bluetooth-next
0c7c851510a2. I also checked application to the affected files on
bluetooth b8897792d795 and net-next 30c32ed49bb6.

On bluetooth-next, 21/21 UML KUnit tests passed, including both
new cases. A separate W=1 build with the USB Bluetooth drivers and
GTP enabled compiled all 11 affected C files without warnings.
The compile checks accepted one valid use and rejected six invalid
uses with the relevant diagnostics promoted to errors.

Hardware testing was on v1. A physical MediaTek MT7922 attached to
UML over USB/IP initialized and completed an HCI down/up cycle.
Pairing, payload traffic and the Intel and Qualcomm vendor paths
still need testing on matching hardware.

Feedback on the helper contract and whether to split the Bluetooth
conversions from the networking changes would be welcome.

OpenAI Codex assisted with implementation, tests, commit messages
and this revision, including the helper rename and KUnit placement.

v1: https://lore.kernel.org/netdev/20261218180609.52-1-deepspace185@gmail.com/
Project: https://github.com/KSPP/linux/issues/140
Base commit: 4ff805cf4b87a56b4ba4cf2f50df50ed9391edbd

Jishnav Somisetty (7):
  net: skbuff: bound typed reads and pulls to the linear head
  Bluetooth: btintel: parse FSEQ information as typed records
  Bluetooth: btusb: use typed accesses for Qualcomm vendor headers
  Bluetooth: inspect device dump control records without pulling
  Bluetooth: use typed skb accessors for HCI and ISO headers
  Bluetooth: RFCOMM: couple frame and control reads to their types
  net: require callers to use the result of skb_pull_data()

 drivers/bluetooth/btintel.c    | 129 ++++++++++++++-------------------
 drivers/bluetooth/btintel.h    |  27 +++++++
 drivers/bluetooth/btusb_qcom.c |  27 +++++--
 drivers/net/gtp.c              |   2 +-
 include/linux/skbuff.h         |  37 +++++++++-
 net/bluetooth/coredump.c       |  13 ++--
 net/bluetooth/hci_core.c       |  12 +--
 net/bluetooth/hci_drv.c        |   4 +-
 net/bluetooth/hci_event.c      |   7 +-
 net/bluetooth/iso.c            |   8 +-
 net/bluetooth/rfcomm/core.c    |  65 +++++++++--------
 net/core/net_test.c            |  96 ++++++++++++++++++++++++
 net/core/skbuff.c              |  12 ++-
 13 files changed, 291 insertions(+), 148 deletions(-)

