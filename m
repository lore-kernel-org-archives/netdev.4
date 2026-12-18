Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617272;
	b=W8pYekm/1mUcul4SDCZAASMySe6xARGtv2nv6wl7+wkiEBfZoqeWV4JC0xb4UKAw2tdE
	 H/yqiKEMEVEHoqa0slvjrrqMcTje3X7YRTPwQK/CO20lttwmRT8RKDBbG0agwz4TdlaXW
	 6Os89sgdF9DntZcwiDConhebgwQB5rdL1+Nz6og4lVBmYKAPLTHONIyWY/mkSWTnVIDW2
	 F/OonpDe288F7BjO1adI8R4d9HeRu6Jzi+eA/Khgw2A8fBwPmmxk53qBPM3CHi3/LudBh
	 7kSrOv7Exk3NPcI4rOsx1QWWLoUOwZ6mAVomo8aAPyM+/AdfrSPXIqhcHKVeDde8nuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w6u8Os/5LrfQx99dPqrNnoC+EX+xvu87ZCuynInYYjE=;
	b=eY+7+A7JWjxMKyEkPpY4YQL1XPmAiWYTgzVqTUne7kTAYPtfUhKQwA2SGv3Nrfcvwm5d
	 c/fUsJn9G5bD9b2UeUMjpNDV8489er0xlC/CKDvad5D64zCFHK9ffFCTbDQrEUv36HSwe
	 s91+C+wSX/vXItSWWym37is1pLw+yWMp3h+NlFSkjOFhOROoKFIWkqc8IMj5NhUBf6Dxw
	 JtSu4IA0LUDjEWjht2TcKmXf7PSfj5gbdHiHZdcbJ2hZgQNSGFGB0l9oXftqvmW9Xy47s
	 s14RMNR1DdaIjq6Js7Wl74WgGwqiA6I7L8TmlhXXIxAVNE4wBw3rDjeAQ3UtBBRQO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mr0Y4Zzm;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3276606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3276606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mr0Y4Zzm
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso4877326c88.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617271; x=1798222071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w6u8Os/5LrfQx99dPqrNnoC+EX+xvu87ZCuynInYYjE=;
        b=Mr0Y4Zzm5ypLt98OV3gKw6h5zNgcp0euAI1/MekIaYEt2rzPMsrwFi8XkKDi6AgSWn
         S0LyRPK+ISx0IdiWZRF0OGuAxJAegfFhuNTDDBdzI0VD//oNtVgzx9chukTxSvLfDlXO
         diFE7tjEIDyOSzDG26lOZSfpx0ojVRiwwCwwGb8m5/jOYYzzBtriZEoRgfrl22nZA3jS
         GhBB62Mp/bWYTqqHmBZJRwd6noh+xRHwfJ5fimnwrk6THTEqPhK9gqR99MJ4EpFFfjTr
         v4kjZePt78M6/wTprPGa4d46KHdNUPh/sC0jRQzWhKMBdh3G8xlACC5EOVb0OvohrNyP
         YNHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617271; x=1798222071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6u8Os/5LrfQx99dPqrNnoC+EX+xvu87ZCuynInYYjE=;
        b=byrK03F0sNaAdO8NbdhgQtRnh/2hjqHtzVQTC4H+N8rXH+PQ0jFvr1s4GXR97EF3Ok
         q4WwaqOeiXBptnSCMeRi9qXnwKypWSBLkHQZxg2lSZYquVuxaxYXPyeD5HdvttjrJsha
         Yzoa57c0YqGV0bVMKmi1UVzTIgaQnzwAbe7AnG5kmr665yVOH0wYswvhx1mtsGApEmY4
         EECOs/8wG4eXScsvO6WrbbLiYlH7sZjMDSmh/LKR/7plHYF6apVYcJPb5fT1zwtKNRgC
         kXsOjm6UKgdaLjrKZu8XwldWvbTNty6/A9OYggixZ1iFY1+B8S/ZjH3Mias9ISRVDtOU
         9HBQ==
X-Gm-Message-State: AB4q+uEp3KY/Wim1h5AwiGzhemcVbsLVEH40M9SrnDMzfMmKAogMo5JS
	gXyl/Q6OsnLN3snd9zKVaVwABaN2cHys0LqcyMEMBCgJNkFMWaTDyAzD/veN3GzDw9o=
X-Gm-Gg: AZFdTZfwaNCbuF+fvEMj6xeaur9mTFso+vqmZD4qKsyDWZmkuUvDArHGovCd0eN/Tdj
	1JLiKyKPZyo8W6jlz38J4IbORPWCUBeOp0Sm5C3Xgb2mK9/Ji0zTd48jZi+oUHbAlOL+FPAWINX
	P2yK29jp/Xig4YOeoxyZHeuPBRNCjPTOIWS/SrSpMHVg5OpT3RQYAqHzuxMYRz7WWTAkYUD9bof
	QzKjf0sPT3ziO7UmmuMG21iF4Se+wbsNEncwonZkoJyDq5olfhVMoQSigeEpoDUWE+LppmHdKUi
	+Zgk+clXMwWV6mtE+6y+U1fzljhgo/+5B0hqbuKN3dGxevK5+0wAJE9l0w2NmsgYWQpbd2D/muw
	1cBqr0feb19Ndz2nOtiKlaxlbH0ZYHAHxPokz+V3yx3aHy+RlhBs2SjIr8gBrwKunkZAFparQ8B
	gW1rq7DmzmK5TDC3VtBWqWJ86bXu3hggkGb2vFaavuwFt9H0cBSbDHmEOoHp+1OL13J5ljqkVC9
	W0kf6dqY41xLfiqSLjPAMT+yy7P4S3zSZRvuIx791R0aXZSBGkSpRxGI8+86tyrJaILJShirtR5
	I9poUTUY+8BWWOxJbiHeIHher5WrzisQKVmxVEssxvoKYtc1hsVCCnUphgyCFyLhbZiNbAHt2Kt
	uumY5/VTNjPyA4+AYA4QvKgImzBTc
X-Received: by 2002:a05:701b:54:10b0:15a:2b63:a0cb with SMTP id a92af1059eb24-1bc0acc8113mr6834942c88.13.1797617270799;
        Fri, 18 Dec 2026 10:07:50 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:07:50 -0800 (PST)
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
Subject: [RFC net-next 0/7] net: check linear skb access and type Bluetooth reads
Date: Fri, 18 Dec 2026 10:06:02 -0800
Message-ID: <20261218180609.52-1-deepspace185@gmail.com>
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

A direct reference at skb->data can cover only the linear head of a
socket buffer. Total packet length includes bytes elsewhere. This
series takes up the typed access proposal tracked in KSPP issue 140.

For a fixed record at the cursor, skb_peek_data_as() uses the existing
linear-range check and leaves the skb alone. skb_pull_data_as() uses
the existing pull interface, checks the linear extent, and returns
the original address on success. Both return read-only pointers. A
failed operation leaves the cursor and fragment accounting unchanged.

The pull path uses a direct comparison with skb_headlen() before
__skb_pull(). Its size_t length is checked before any narrowing. The
non-consuming path widens skb_pointer_if_linear()'s length parameter
to preserve the width of sizeof(). Neither path allocates or copies.

Callers that need to read across fragments can use skb_header_pointer()
with a copy buffer or call pskb_may_pull() before taking a pointer.
Alignment, the lifetime of a borrowed pointer, and the length of any
variable tail remain the caller's responsibility.

Bluetooth is the first conversion. HCI event clones still include the
original header. RFCOMM still linearizes frames before handling them.
The Intel diagnostic conversion separates common fields from trailing
OTP information. The Qualcomm handlers keep the existing receive and
transmit ownership conventions. Once all callers use the old data
pointer where needed, the series marks the raw pull result __must_check.

I would appreciate feedback on the names, the read-only result and
whether the network and Bluetooth patches should travel separately.

Validation on x86-64 User-Mode Linux with GCC 13.3
  * net_core passed 33 tests, including the two new cases.
  * The extended KASAN and DEBUG_NET build passed 34 tests.
  * The Bluetooth ECDH and SMP self-tests passed.
  * W=1 and Sparse on 12 translation units added no diagnostics.
  * The 12 objects also compiled for i386 without warnings.
  * Local KUnit fixtures compared complete Intel responses and both
    RFCOMM RPN formats.

Hardware smoke test on the signed tip with a physical MediaTek
MT7922 (0489:e0e0) attached to UML over USB/IP: firmware loaded,
hci0 came up, and a down/up cycle succeeded. The final counters
showed 110 HCI commands and 110 events with zero RX/TX errors.
This did not test pairing or data transfer. Intel FSEQ and Qualcomm
vendor paths still need testing on matching hardware. Reports from
testers with those controllers would be welcome.

An isolated linear-buffer microbenchmark compared twelve alternating
pairs of kernel boots. Median paired deltas were -0.017 ns for peek
and +0.023 ns for pull. Host variability exceeded these differences.
These measurements cover helper costs only.

OpenAI Codex (GPT-6) helped select this public hardening project,
design the API, draft the code and changelogs, and run validation.
The prompts requested a production hardening contribution with
regression tests, a performance comparison and upstream review.

Project discussion
https://github.com/KSPP/linux/issues/140

Base commit 4ff805cf4b87a56b4ba4cf2f50df50ed9391edbd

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
 net/core/net_test.c            |  94 ++++++++++++++++++++++++
 net/core/skbuff.c              |  12 ++-
 13 files changed, 289 insertions(+), 148 deletions(-)

-- 
2.43.0

