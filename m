Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773944;
	b=o1sdnKHj3InrqW4+ITbl5upTWMRAoaqRgt9AYCplh2lULzgJDqxAD7N+oryhtNfuDP3m
	 ygkntHFjb3s1C5UOume7wdD472LxABvlgjEtGESlB6JUXZRib/A9D0qJyiOeL70FxCbJo
	 WQngS3TBpxfQWOQGt0yKMQaAvDleeTdUnmvv9/nAsP8QwYxhpsxsACMYUwleroG7zI8lP
	 IVlfcv8zW4vm3ytCuqQardxQTOClsjmYSOAhGvtXnvEYE8L4g+aoJJGkKKIlMTW9sYH8v
	 Z/YOjW3xRqAdbQX1sMJK+pZ59b/HkR+8Sm/NulFhIUo4nWq2wjnoxVm3xs/mayfk14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=U5fDRJlOdKYcGZEn7txpNL14L7KsVSgUxfijA/VimVk=;
	b=PpyeddzM10RwuiE/ggsTdwWWqGtm/AUtZO3McD2pZ0NOs5xKO9PcX2e69zWsldGyQhsl
	 y3eK3m92mb6vNSXH4oODD4MCtODkjDHbMoXZ/DXCdcHp38BsGIkGqqFP7aOuYFUtbqc0I
	 2aBVddWY+ZhinllnlCjtN60sV9fZi1AC5W9UhgGaUb04hoyrc9mGvP+AZgjk4zGGNW2IH
	 AZbwpekhub7YnyHB8ddiGBgTmcR2qeN+SrOgGeCfLNOqyZpT+XYRdbtW75vxDYCAKmNh9
	 INbruCO3Ey9PSLxt4CWjaIY6gWOM0EFAIxxRq7TotJNkjFjdFVnlHgLUPAy795MW99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLcQIx9o;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B55606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 03:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLcQIx9o
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1d6231bbce7so6019954c88.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773943; x=1799378743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U5fDRJlOdKYcGZEn7txpNL14L7KsVSgUxfijA/VimVk=;
        b=SLcQIx9o4g8nrvKFiKwtxdCcotw9PMOlw1xD9pwL+wsLI0MOkWQLTUHdgSQ+iHl7ou
         6n2ahRIFLZfpx+GGFPGGFB4TVu0wxNVKDn9WWlqMie6/rbSPQePi9RG6m+4197M0nllp
         sscal5H265kgCuozI/ylY/0WiCSIli/lERf/9y7z4a/6/WDTdAi6HtpDeMIvCkSVwqtO
         qJKo5XpJsthqjt5sIVMXLu0onM2RzDmfg6LOUPN10AelzKUrfP0FFzMVwCGOOuuKqYiu
         fd/L8GIKcyzEc3IKDvebWaDtEb6QxXSJsvKPPAKwY9QV7UtV7PtPZKHFiqwjXslF2slX
         cTPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773943; x=1799378743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5fDRJlOdKYcGZEn7txpNL14L7KsVSgUxfijA/VimVk=;
        b=vIaf3U62NM29h5S769VWqJmFJltC3BULGJN17P9dAYlDzbsepuPPJMLx7yo/RgIQTH
         iDu/YuLFrqvk5t1jhfcG47SjOrrsIB+CnVBqczcnY8vTbkhUpYjynBc9eoSolYGSFKjE
         tyiWiUnzOgkyS1T3WoSsA7DhdTu320F5FmGjYCLy6RdtiN1rTcjJ1i/qnbzV2PwNLQ4/
         saFgm9ItFbs+1E02Fker7camaqB0F8OwI1gepCC+5d8rH4cHxQxziRqzDdLMzvwtB882
         obj91aPZhcWftBSxbn2c14iQliCzqaHIq6oCga6vqJcEzK5KrO4Mcc2OnU0mcYVj3dNJ
         +osQ==
X-Gm-Message-State: AB4q+uEd8eV/lB7GlXIbV5GDKcfFxizF0iVeI1EL7TZ5KjzqNW4qc3L1
	gZD0eGfFO7P/afw3ywtV74cBcHddVuJpZkrWaVsrbwyCfhOod1gxDv6G
X-Gm-Gg: AZFdTZfXXNfo1nhg4x+AvE0yQbaVoztQaa5/UcQasyMoBJxFWZasB/HCYptNxnc1Qfc
	uc8U+YQ7MkOJw25nxNM9otZS/5kMyaoFSTHXABxSPOGX340Ch1e+JOgr6U2qJSLjD/7+APod9ob
	azxo4n+djFai2C9SGeMxMM2DILMQyLQaEyS6lHqtb8T/YS+4vwO+BF6b7n24nraK0cp8Oh/mEIq
	WphWCp+uFmRiJF8dZDOOrIXOV0ajjxbqiiD9LfzhBQsjPbeSqoTd0rO2EjQTv/hGYxDby0O4VaO
	GA7AvTbqJLnNymgCYFRP9Ndu9z4a4lhYWpbJN0PErwDPulvjzdRoiPCkVw5pF6iT7IMWFKXPtq9
	7ENdIWqRS83tdjXm+eDfLJnVhhk1vWO3dLfbJfe0tLmFabwfjynfhTtZQ2PRl9moyu5MwJup7z9
	slb/QMkGgQ8NeLrzxBHZAe0hcmEfneMoQT6fkr+uGoP8Pps7BFLloMeC4g3TKXPUnDgceHhdWVr
	RO7urup5DK3x8z9N/l3Dw1SyDOhJCGIg4SsnW67f5xgVkkSTfpB44/cEnW+jxQxuy1jTos21nH7
	0TYJyGMyYQi0tggGICg4si8ZuSrL453+ytW0/pbw627KJ/2OSAG8iD78wtD+B8lWNhULSuyjjsP
	rRpKqGCqlhDcZQYI6ALciZYnWwe5F2u7MrDiY8dC2+eVZRRm4HQEiCP9GF0ynlGP2Qvbgcb3uGH
	YAoM/ZGl+Xv1GTBHOcPule
X-Received: by 2002:a05:701a:6990:20b0:1b6:21e8:bb7 with SMTP id a92af1059eb24-1c9b93e26f0mr31026365c88.26.1798773942737;
        Thu, 31 Dec 2026 19:25:42 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm115605096c88.5.2026.12.31.19.25.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 19:25:42 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	dima.ruinskiy@intel.com,
	kuniyu@google.com,
	richardcochran@gmail.com,
	gerhard@engleder-embedded.com
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net 0/4] net: convert dual-timer RX hwtstamps in NAPI
Date: Fri,  1 Jan 2027 11:24:27 +0800
Message-ID: <20270101032431.31469-1-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This series of bugs were found by reading through the netdev_data when
trying to cover this case in BPF Timestamping 2.0. So the ultimate goal
here is not only to fix bugs but also simplify the logic around struct
skb_shared_hwtstamps in the extremely limited space of skb fields.

Commit 97dc7cd92ac6 ("ptp: Support late timestamp determination") added
void *netdev_data to struct skb_shared_hwtstamps and ndo_get_tstamp() so
dual-timer NIC drivers (tsnep and igc) could defer RX hardware timestamp
conversion until recvmsg() in __sock_recv_timestamp().

Carrying a raw driver buffer pointer up to the socket layer causes
Use-After-Free bugs and kernel pointer leaks as patch 2/3 illustrate.

- Patch 1 adds u32 hwcycles in skb_shared_info.
- Patch 2 converts tsnep driver to populate hwtstamp and hwcycles in NAPI.
- Patch 3 converts igc driver populate hwtstamp and hwcycles in NAPI.
- Patch 4 removes netdev_data, ndo_get_tstamp(), and get_timestamp().

Note for stable: Patches 1, 2, and 4 are needed together for v5.19+
stable trees (e.g. 6.1.y and 6.6.y, where only tsnep uses netdev_data),
while all 4 patches are needed for v6.8+ stable trees (e.g. 6.12.y and
6.18.y).

Jason Xing (4):
  net: store RX hardware cycle timestamps in skb_shared_info
  tsnep: convert RX hardware timestamps in NAPI instead of netdev_data
  igc: convert RX hardware timestamps in NAPI to fix UAF and pointer
    leaks
  net: clear netdev_data and ndo_get_tstamp()

 drivers/net/ethernet/engleder/tsnep_main.c | 23 ++-------
 drivers/net/ethernet/intel/igc/igc_main.c  | 42 ++++++-----------
 include/linux/netdevice.h                  | 21 ---------
 include/linux/skbuff.h                     | 21 ++++++---
 net/socket.c                               | 55 +++++++---------------
 5 files changed, 50 insertions(+), 112 deletions(-)

-- 
2.43.7

