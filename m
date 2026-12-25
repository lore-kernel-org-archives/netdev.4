Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177449;
	b=GjgVpe6GDaDubhowI9ydllwC8iTm9NlIC8rk4/B3f1VW5hhI0O9jIkTsGhTpFmBbuFRW
	 FtgLzTfwASMlK8ncI0kBU3QKoJaHMp8Xwsj19MltO7+r9r1CdSnlMMF28FxdX+WviAqSL
	 O1tEHKzpkQ+IX735tqJuCRz3B8FdSN6MVVd3WRyvJC3AYLrO0AM/gtVzLba+hY4h81x08
	 4OpyMwUVrrZYvIc0sOVtxoNYICaMLNppfhlxZahhRYOmxoorLImlj2mSHDDwLf3+MGrLz
	 K4a2z2FDnFjVoQbthjEJnN2Qinbs861cM2f2E/3dHrRkxuHs/VOuyPyJQZPyXTb4NBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177449;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=YMCZ/z4Gt6msyyz1w2h2RhO/9TFRL1zPkidhWzqOQGI=;
	b=t1e7CF+XlnsQ6GxDMBhd2C9tFM7KlhgJMIhyyerp7ke9/HbFx9JbR1xCFQZEP6fL19mV
	 dAp/tuVdcCcJnIO4JtoG5ZtYAZUWFpyQGLb6vVz7XODxVUa+0y4uMUJZe9/XqZ4EaIXla
	 Z4joLc+eCIHmuh3y/09BZ5tokekyZj+m4egyvXO1k4+fFoQoiTHU2QxAI4r5Gv7I0lFVy
	 oeZP3uDZ31hfxa2313qh++8xSqYUm5a/n4Xi/iIEB9/H61b8GTohT4HSwrqtTSWbfMG7v
	 /ADOI/AweutpUmZg8ISbwZDUtnmWuQkiz6Gv8YN0/DSP6PqS+sq2Mt5ACc5ebLDoEZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=C9wh9TUo;
	arc=none smtp.remote-ip=209.85.161.99
Received: from mail-oo1-f99.google.com (mail-oo1-f99.google.com [209.85.161.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4753D606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4753D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=C9wh9TUo
Received: by mail-oo1-f99.google.com with SMTP id 006d021491bc7-71ec031ae62so1871357eaf.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:44:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798177448; x=1798782248;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMCZ/z4Gt6msyyz1w2h2RhO/9TFRL1zPkidhWzqOQGI=;
        b=LoBGwtSHDao802Uqu+gtSuUJKBDIK1flXvA5j4+bDpQWyOTW9Nqi/C/AEmYgtfoN00
         gNKH10g45cjsGD0JGdhmKUU+1B3LrgT0iBavPOlAqkLO1WU2uH0nu7Kfe7cyZHaGaj2Y
         HAiSywefb/5AN5S4cZF8KAf5F/Cx9AFRe1C7SeKd+0Yih3Y0M0m74Kq/yrQ/AJH5AE5n
         nNcqaEIhUV/OMZsFvkZ7RRHJpFf64p0zEjfhSn1S++jZCATrg1nxYxg9IhYDFZUmtE5h
         7iX/iwFuMnpaVvOgWa2/ol0MYN1N9Z5toD4ch0XShz7ZBr5zeF5pq2pBAphD5HBWViVt
         xyow==
X-Forwarded-Encrypted: i=1; AL+hErEVp0ANS2A/k7PkbUimRmrero4A5KV4DrEoTBB9Ov4snx+l4OW2fuPnlBldRXeBXVcBZqPjLoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9LqqjsUeSSscdmmrEI89XH0XwXFMTGOeZrWRsC8ITimZ3Ov1A
	kUgKXizCHSsW7M4NrjEXox2D8gPuJq4phoX6GZriZ4zp4ZGehk2RJ71lk3UCTPoAEg+qFSpJ6iv
	Tmfjv9UVKGAQh3LzudiUIqpJbJictdRO0ymwmTu0/iHMEKYlz85NvzIN1PQprhtJTPe5ZM5Zhl7
	64LNwE+AoteCPHjTt9MQLQtBPDQ6lmQyy8IcB3haXsiwXI7ZMMWLkZIHEeJZxDOkxYYKHoSCMdb
	M84pud2AwQ=
X-Gm-Gg: AZFdTZesE2nZ8CI6EHuBhq4XLblDAVAWEMXAjHmE5+L6RvkuMi9oYZ8NGD5V0DupGG7
	tYeoFv1OINAt4akbR0so0XKJQ8KOzqsgRz7jHCN67zF0VtSbXXmip18WmK0wp8k9nwGLDQmgekE
	+WgAZQ2pm52Q81C7if9oZKVkfcQOriHYWQctPnUYhxAC2TvN6P4XQ1CjVvwCks+x7BLY3LtNrog
	gHSXxRWeFp21l7AYL4I2tt/R8OOXMPDT801vy9oc+ksc02QF4SwPZ5tmla55opZvBCv64jDHlx3
	UuS5RPNI7/VtoIsYHsNiWjdoKzdRD2qNrFz7rukFcPURIZWrNDOfUpcchH1LORVSml3I31t2lUr
	nxceXLnuRI/8tAeKnwzZdG1FiXrvvChsO22tp0yEVKDSx0YKFIBbWxh0OTmITu1OJQ3DXDIDLg3
	wXoFHUbhh0IvDAf2z6OVDdu9Zo0rjNru6N+TuEhW2uNbRjLguL
X-Received: by 2002:a05:6820:1502:b0:728:f2bc:2c5b with SMTP id 006d021491bc7-73abcd6299cmr8847103eaf.7.1798177447937;
        Thu, 24 Dec 2026 21:44:07 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-72e69fe9a70sm511583eaf.35.2026.12.24.21.44.07
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 21:44:07 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a9d455ee4so7570551eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798177446; x=1798782246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YMCZ/z4Gt6msyyz1w2h2RhO/9TFRL1zPkidhWzqOQGI=;
        b=C9wh9TUoFp8AyQ/+zMs77rCYJKMN0VFzQd0xdWMnaohy+PssC8NiKHIrvbjp4YFyzC
         YCGA1H41QxsGIuv6fGQDANP98IFWa4G9ua3+zV3FJIghXx5PNql0ffxC5Bmd4SpUoPCB
         VYNdeOmPDY7jXwW3/MwT2KUAIsWjxjcL/j2KI=
X-Forwarded-Encrypted: i=1; AL+hErG5MDR+CQJFna130p/rBwCGUPJAnPgoHA+MFAdBujxh6rqw434uk9nqAefE2Pqpl24iOTK+Ifk=@vger.kernel.org
X-Received: by 2002:a05:7300:d0c:b0:38a:59bd:592d with SMTP id 5a478bee46e88-38b1429a18emr16237542eec.0.1798177446037;
        Thu, 24 Dec 2026 21:44:06 -0800 (PST)
X-Received: by 2002:a05:7300:d0c:b0:38a:59bd:592d with SMTP id 5a478bee46e88-38b1429a18emr16237505eec.0.1798177445327;
        Thu, 24 Dec 2026 21:44:05 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm55916335eec.21.2026.12.24.21.44.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:44:04 -0800 (PST)
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
To: michael.chan@broadcom.com,
	kuba@kernel.org
Cc: andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	Pavan Chebbi <pavan.chebbi@broadcom.com>
Subject: [PATCH net v4 0/4] bnxt_en: Bug fixes
Date: Fri, 25 Dec 2026 11:16:43 +0530
Message-ID: <20261225054647.2304552-1-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series fixes error handling in bnxt's ndo_queue_stop/start
path.  The bugs were found by code inspection while preparing RSS
re-flush support for net-next, which will follow once these fixes
are merged.  With RSS re-flush, a queue restart updates the RSS
table instead of clamping the VNIC's MRU, so traffic on the other
queues is not paused.

Patch #1 stops DMA when a ring free times out in queue stop.  Patch #2
unwinds a failed queue start instead of closing the device without RTNL
held, which also covers bnxt_tph_update().  Patch #3 propagates MRU
update errors that were silently ignored.  Patch #4 restarts DIM after
its work is cancelled.

An AI coding assistant was used for help in preparing the patches.

Changes in v4:
- In patch #2, move the RX ring buffer reset shared with
  bnxt_rx_ring_reset() into a helper and restructure the commit
  message (Joe).
- In patch #3, stop at the first failed MRU update when clamping too,
  as a hung firmware would otherwise cost one command timeout per VNIC,
  and explain the READ_ONCE()/WRITE_ONCE() annotations (Joe).
- Collect Joe's Rb tag for patch #1 and Ack for patch #2.

Changes in v3:
- New patch #1.  Stop DMA when a ring free in bnxt_queue_stop()
  returns -EBUSY to match the improved logic of bnxt_hwrm_ring_free()
  since commit a21be382802e, as the path is reachable on start failures.
- New patch #4.  Set the DIM state back to DIM_START_MEASURE after
  cancelling the DIM work in bnxt_cancel_dim() and bnxt_queue_stop(),
  as the cancel can drop the work before it ran and leave DIM frozen
  in DIM_APPLY_NEW_PROFILE.
- In patch #2, release the buffers and discard the pending
  completions when the saved queue also fails to start, as a memory
  provider unmaps them as soon as ndo_queue_start() returns.
- In patch #2, stop bnxt_tph_update() at the first failed restart, so
  that restarting another queue does not program a ring without a
  hardware ring into the VNICs.
- Patches #1 and #2 of v2 are now #2 and #3.
- The series was tested on BCM575xx under traffic, with injected
  firmware command failures, RX ring allocation failures and an
  injected ring free timeout.

Changes in v2:
- Drop the RTNL patch. Callers such as devmem bind and io_uring zcrx
  already hold the instance lock and cannot take RTNL.
- In patch #1 (previously #2), unwind queue start instead of calling
  netif_close(), and schedule a reset only if the saved queue also
  fails to restart.
- In patch #2, (previously #3) mark the cached MRU accesses and cancel
  the DIM work again after NAPI is disabled.
- Both patches were tested on BCM575xx with injected firmware command
  failures and RX ring allocation failures, under traffic.

v1: https://lore.kernel.org/all/20261207093307.1598229-1-pavan.chebbi@broadcom.com/

Pavan Chebbi (4):
  bnxt_en: Stop DMA if a ring free times out in queue stop
  bnxt_en: Unwind queue start instead of closing the device
  bnxt_en: Propagate MRU update errors in queue stop and start
  bnxt_en: Restart DIM after cancelling its work

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 160 ++++++++++++++++------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |   2 +
 2 files changed, 120 insertions(+), 42 deletions(-)

-- 
2.52.0

