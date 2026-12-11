Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952088;
	b=ZemA06pirLezrRrTQiqrf6e/IH0HowUWgEprVuHFp5/AdlMrz+e/d9aiPonn6AvrNgZZ
	 pa4aro3BJkpFaJV1Zm1BYpvLCC3LEZ9Wmf0uTDDdF9rL55P+kQMITgNAPCStMa/xhpZGC
	 mSfnPCrF9gqIA1rvO7SUSZdLhEGkRk53CtH8f1xS+Bm606iZEcxJp9q+IZzJl9xQPw/+C
	 gR9d7f8llW2MZCSJG2MbZjFA4D+tTBeeDbI5meoL0lTczS1RxcLR5J9RfbjXwAYXYd+eJ
	 MDgUfysk52cDXawhV6V+VKgyFDGNN1sLMtJePEplTW+Ur/uboFdhAkL18HMPt0GWGdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3CkYTk91AqNCfnUafvDvUleF1AymCNRoZIeJzHNUbpE=;
	b=KN4NAquZ2xOBd05jgXrJ4rCXpYLS47fheioXLQIqjsCVNq/WRpLpZiD/4qKCdguZjCpz
	 s6cTPJuXVK/82zPaZvLDCjqaUL0y3THvc+1NKCig7nKeKSiYB4f6iGIv4/tIZce/VfkZ6
	 1UYOWveKs+zjGVT+agURBiPFUBnQdHV1lGxNgRHCBUkO1KOHhN9RBbZxTSxkUZWQSLGsN
	 gOM8mu4/5Ixu1pt8IPi0/brmKWBKxhD59pkIHlrmw7XMEzIFCZ3qEFGcrdMMqLOSjXMfX
	 sMusEotHcPntBc8351Xz2waZ0QxbYxh7+avFhemb/fJU7OapeUOk5t/arvoXOc6rshg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pxqy2aKK;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411DF606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pxqy2aKK
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so97737b3a.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796952087; x=1797556887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3CkYTk91AqNCfnUafvDvUleF1AymCNRoZIeJzHNUbpE=;
        b=Pxqy2aKKW+6iDXeyx37MqkseFP8U/2ZAJbt1WJ6BVPsa1ZNDNUoo3cQTsLWlVQpHJe
         BhBh+/o757evmeKg/Y9KLCu6MbzV5MvqA0djixdtSEOgVi9Xp3cP+n10VVBsdd7gdRt4
         W7T3OOH625pe0cdW8Mzrw8vYblANweG7tyfs+hjzhk9hEw8FUZJshUSKRg1WP0FVPd41
         l5anQC0L+0VqI12No4hX3oETgF+wp7liv3vqhCJEj47EylJuWMkuAHK3h6UImKNyu7si
         wyXRVwI4NBgD4pJwENQsSB5/QVjK63G83/HyvS3SqAU8ciMqLAqOcBhJwdiyZvL7k5Mh
         ocAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952087; x=1797556887;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3CkYTk91AqNCfnUafvDvUleF1AymCNRoZIeJzHNUbpE=;
        b=RK041E1bPXc1GZyfZ/u0wRGTNixpRBhFWzWqdSrlbW2uFB0nGr0vbChKO2mKiFeyW6
         IlonXTzCopOH2a9ahWOI+tuKc0Auto9LJ8YbOKf8c/Ll8DuT2TubtRCicH9cH43h79cT
         C8L4ZrrMmMOlUQB1/cl6EzdUJRvIQZZqgegR5TQIXtXpz3TcQChfMCQtpG1IBTGs2svO
         I9gxJz7J8heqUENAYiE4G6rz1l3J2sIikDimVWXvE30wW2lnK+UbtEJiXpjbMifeVcsv
         IKLIXLewjkLyOZjEiT8k++XrSkpM1FGZ4JRVt18sX4C0hZVGV+BaJuPOdBmUA6CERL18
         BuAg==
X-Gm-Message-State: AB4q+uFSoWMed/2uj2OE4kTT4YykwwXQGQ8Eq2bOMLhjUU7XvYKyLZjT
	iN2Swe/jeDLmDoVC72uu7wCyH95XlTTp25Dpur+sRDitd/zBPAHmq3Br
X-Gm-Gg: AZFdTZf61IJku8a+nXxs5mrVFjhxUAZkzSCHsTVzzlyMEktpKkwjwNM5uueMOUldfwP
	Qi9DJOZV6bl7BbZJLg3covzPmy1ZRyggOwKkB6TRo4XdYhNVvg9fTpXXhTUMd2y4pSJytE0yzQJ
	DLXlNRLTt/lsdnxIavrSg0/kqUAPJqdoo9cf4Ic9uoymcWqkxyY+OYGYSn0rR2pDFPjY57TmU+5
	nf7W/IOTTVKy8aijjd7PWhKXhyiYAgkVLUDYX67oAqKNqb6nbHLoV4CdLaai3Z1M0A4as+KpPJ9
	VZN+jKuI0x90VoEYpR1klna7nhXqHBnna2RJiUyGa8419IfbdbgHiERXi7fBRlCvHXxgvWOrLaR
	bQFobbyXp1YwKt4N1OxLQJAJxgxooO+ByvaWX+j2Isfwr8IHRboFCpumbCKqjZQjFy2YCWXMM23
	afUkUnSRJI3H4u+2lsgdnrRIp8ME1+0zUrJWhiOk1hdlBDyiI9DGUy4XJF8XFK8U/9zihSYAjyr
	BzgWqpY2AD/NmEV7fL0geFOTfPFMpJ6hqTmBFF+GgUHLoVtqMSsF+Eu4AHzk7wSBJu9dN2e9aI5
	O46DETbwWL3BJXmciylh7qZ6+cyBsLDH/go6M1ll3O0rsPTvvOHFz1fQW7uNwq1SDfd3YtTmWSU
	=
X-Received: by 2002:a17:90b:1cc3:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3b8ba8626d8mr658262a91.61.1796952087494;
        Thu, 10 Dec 2026 17:21:27 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90e89a9sm804862a91.0.2026.12.10.17.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:21:27 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: intel-wired-lan@lists.osuosl.org,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	sasha.neftin@intel.com,
	=?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
Subject: [PATCH iwl-net v2 1/2] igc: restore hw_addr on resume after a failed register read
Date: Fri, 11 Dec 2026 09:20:56 +0800
Message-ID: <20261211012057.3209941-2-fxgsell@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211012057.3209941-1-fxgsell@gmail.com>
References: <20261211012057.3209941-1-fxgsell@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When igc_rd32() reads all-ones from a register it assumes the PCIe link
is gone, sets hw->hw_addr to NULL and detaches the netdev. From then on
rd32() returns ~0 and wr32() is a no-op. Only igc_io_slot_reset() puts
hw_addr back, so recovery depends on AER reporting the error.

__igc_resume() restores PCI config space, resets the MAC and calls
netif_device_attach(), but leaves hw_addr NULL. After a suspend/resume
cycle the interface is attached again while every register read still
returns all-ones. The driver then reports a link derived from the bogus
STATUS and CTRL values and runs into a Tx hang:

  eno1: PCIe link lost, device now detached
  igc: Failed to read reg 0xc030!
  ... suspend / resume ...
  eno1: NIC Link is Up 2500 Mbps Full Duplex, Flow Control: RX/TX
  eno1: NIC Link is Down
  eno1: CTRL            ffffffff
  eno1: STATUS          ffffffff
  eno1: Reset adapter

The WARN shows pci_device_is_present() was true when the read failed, so
the device was still on the bus. The only way out is to remove and
rescan the device.

Restore hw_addr once the device is enabled again, at the same point
igc_io_slot_reset() does. If the device is really gone, the next
register read detaches it again.

Seen on an I225-V (rev 03) behind an AMD 600 series chipset switch, which
loses MMIO access roughly once a week without any AER report.

Written with the help of an AI coding assistant (Claude Opus 5.5),
which found the bug and drafted the patch and this message; reproduced
and tested on the hardware by me.

Fixes: 9513d2a5dc7f ("igc: Add legacy power management support")
Signed-off-by: François-Xavier Gsell <fxgsell@gmail.com>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..da96dbc57535 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -7556,6 +7556,9 @@ static int __igc_resume(struct device *dev, bool rpm)
 	}
 	pci_set_master(pdev);
 
+	/* A failed register read may have cleared hw_addr. */
+	WRITE_ONCE(hw->hw_addr, adapter->io_addr);
+
 	pci_enable_wake(pdev, PCI_D3hot, 0);
 	pci_enable_wake(pdev, PCI_D3cold, 0);
 
-- 
2.56.1

