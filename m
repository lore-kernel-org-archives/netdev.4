Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952085;
	b=lDA1RSzywGwGxoPC59MV2n9d0tBN3tyC6WzTRSQ1imZ03rNb5VHUaQEYm8n1JdvQgV+n
	 fJU3FqjK0JfYxhOs+cIuDXR+ejvhkZfPPaFHfkfyuaVUGYGoes+G/AZUc9o6f0KhpeWe2
	 sjA0PwCPQLsuJsuexqL8CoZRGvUl8PKU4tGfueQd9mN7ou0I5KyvbhNVzJrH1qEFTcmTE
	 nhqVd7C3UfDV1yNmb/EAe1L+PpU58H06ILardMPSwrBNSA6hUAkZ2ROKNeQi7A9oF/5Gn
	 nHqZChK3kz9PEunWPI2+oRKnoKrSsGefZ8S1mzasCfuLjYN4NHsU4lNsvMlNBc2Nygw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0zWTmcNptSVVNrw3fyy4Wed6YbLlK906KOVchpLl3Ls=;
	b=OtYm1syNQ6Pa9VPwj9wnpB3tMSmAf9AJ3uPFr543zlXvuDKbppn1zr0SsWAPc84SKett
	 UdxYDMKnmzt9yXk6pSx2VaxS4xua1kBsNSDtXAChvdXpjtiKIGw7SyfYMxy263iQUvcly
	 7/ycSCpRa7UDfE/kerFDhre1AQj3oclj7DT+sL1hgy2BduYfC4yHtiSumWDj7OYDxluhA
	 K7NoXR1omtXPfOKz7ZQlCzHH2GufxBrxdHhp6BK+LynIBOkMQs+1FHaqJpiazx9CmyAQy
	 8ga4WbuUKUvJ2czoRjqvn+D+BjaAMgqEcFQSNwwfPGZDAqvnJAZoJJJsUsdx9tuE/+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQ46zPZx;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32113606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32113606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQ46zPZx
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso190091a91.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796952084; x=1797556884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0zWTmcNptSVVNrw3fyy4Wed6YbLlK906KOVchpLl3Ls=;
        b=XQ46zPZxZCTfYuvXYDbjFgyx44Nix5+SaEMpZaI/wUc+zNIWChsrryU1DhKozuu1g5
         tANNVsWP6c9AMr+D0dQTldAmAXtlo6ldX2dzJVqDrOnAElQrIzEombfEg+Z6q0Q6qRbq
         oyeqcjEBwNeZ8WHGZJJUR7N8fnPUvb/hCu8kNnltF6QG0ya493/oJgOvrN0PkcrgN/c4
         lbLh7EfjLfUAG41Y7srfEWMTiBwYvSY2VPD55gG/Fwy79egAfektf5hyHYT5QNCGSX6u
         0oSoZrxcm0m0NMQA7beY3pveFJXrfIjDuy6mnAzQdToOSsc7nuDuvEPiu32xI778LJqi
         YmyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952084; x=1797556884;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0zWTmcNptSVVNrw3fyy4Wed6YbLlK906KOVchpLl3Ls=;
        b=GvyZpPQo1BQW1orev/XNhq1AtgY31kvmTLCr1ILgSfAo1Hd8IgwX2prkMlU92es3CR
         LrhNfTsJ1l/l+LkQGdwS+juHVNeXAKeJbwBFVtwqIRHVV5f5exnOp4Ws80cRpCQVrpeo
         zGHeBUAHBSJwfecZN0wWIFdZFd+iCIxbmnlV5E2Cd/08ZkACJX5ENsWZ6hLAXZqitoe2
         NpjLDx8PYyCrFi4sfEvdibbg1bR1HXcAsEbglCQUKTAKQnNY13s9IOE4YgYUsxvNn5d0
         TOZsINBYmHE8Te3Xf6YQPu5Yy7cMA+n6AqH89LUEQNWB84TvMcbTKv7p+zKbt03UNFYk
         H+QA==
X-Gm-Message-State: AB4q+uED4IJ2ALZcK404AklWdOo0nWYON7Yba6Yz7gHIwmTylL8fQVXE
	vwoXG76CWRMIJ52TxDMFzRYhy1BS1Yys9v1L67rg63iWpES7kTuKccLC
X-Gm-Gg: AZFdTZfQIc+Xx03kMfV5CpxUcmugjzH9k68wKNlyh6xkqJ05ffNQ5vHqEQnXUzd8hIT
	QVKjy82ePejkHDVCv9Rp8/lWHMU3PnPkqusrHRx62UTnNLVfj4tkM/tkXZc3+y3lrHAdjOTih4M
	j2ZXa7qDOrmilvm02dd4XIp2QiHi7hI+oGXG4rhzx5j2Lby78lRcPW3cKxRclK2vP1IX2zakcQi
	YN+d9CrdWPd4XBl18X+3X86JnjbfK0yOHFKFyBVnsI5GmPNIMLc+IBNOCaGxNfg682FkPaeegZJ
	odvFcsLWxWdcN+CLVLG3ykWjav4cshxQWkyPw9HaNihu5PnEIryzxOsDkqMiqzun+CD9GaVxV7u
	d5BWWGTNeQYElBKBSJBfD+ve0zdR4cAUPtqoBnRlLYnCIwtHT61bL/bljWpQ1o4hwIpcQdhTZDh
	DZwpHwDt4B6aaOWsHC6Vwxl1txJC1OwhZnqRulCwq0HspWBCzNHnu28+vcIlkftQae6BqsScKoD
	QUISqK/EAj+aRbNz5B94QiXD7wycHWSiHcwlWHt90I3r/U79sIjFagkFg4eSSuv91drqWJFXqGd
	V+1X/VHDFjGWpfgBHhT7GGX4RR0KJG65444kBL7LRjIVudSIg45vssHqXaHyPXFFdGeYNnDxL20
	=
X-Received: by 2002:a17:90b:2f07:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ba8350dbmr793634a91.35.1796952084337;
        Thu, 10 Dec 2026 17:21:24 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90e89a9sm804862a91.0.2026.12.10.17.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:21:23 -0800 (PST)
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
Subject: [PATCH iwl-net v2 0/2] igc/igb: recover register access on resume
Date: Fri, 11 Dec 2026 09:20:55 +0800
Message-ID: <20261211012057.3209941-1-fxgsell@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a register read returns all-ones, igc and igb set hw->hw_addr to
NULL (igc also detaches the netdev). Only the AER slot_reset handler
restores it, so when the fault is not reported through AER the adapter
stays dead until it is removed and rescanned. Suspend/resume even
re-attaches the netdev with register access still disabled.

On an I225-V (rev 03) behind an AMD 600 series chipset switch this
happens about once a week: MMIO reads return all-ones while
pci_device_is_present() is still true. Config space taken after one
such event shows BAR0 and BAR3 reading zero with Memory Space Enable
still set, and the device's AER registers hold an Unsupported Request
for a read of BAR0 + 0xc030, the register igc failed to read. This
machine boots with pcie_aspm=off, so Linux does not request _OSC
control and native AER is off; nothing was reported and
igc_io_slot_reset() never ran. As far as I can tell a UR on a read
is advisory non-fatal, so native AER would likely only have logged
it. The same symptom is reported on other AMD boards with I225-V and
I226-V.

These patches restore hw_addr in the resume path, right after the
device is enabled again, at the same point the slot_reset handlers do.

Tested on 7.3.6 with the I225-V by clearing Memory Space Enable with
setpci for a few seconds to trigger the detach, re-enabling it, then
suspending and resuming (rtcwake -m mem):
  without the patch: "Link detected: no", register reads stay
                     all-ones, interface unusable
  with the patch:    "NIC Link is Up 2500 Mbps Full Duplex" after
                     resume, DHCP lease and traffic work

In both runs the suspend of the detached adapter logs AMD-Vi
IO_PAGE_FAULTs from the device, because the driver cannot stop DMA
without register access. That is unchanged by this series.

Not yet confirmed on a real event: after the one real detach that
was followed by a suspend, the BARs read zero again a day later, so
either the restore on resume did not stick or the device lost them
again. Recovering a real event may need the BARs checked and restored
at runtime too.

The igb change is compile-tested only (W=1, no new warnings); I have
no igb hardware.

This series was prepared with an AI coding assistant (Claude Opus 5.5 in
Claude Code), as noted in each commit message. Over one long session I
asked it why the NIC kept dropping off the bus and then to prepare an
upstream fix. It read the kernel logs and the igc/igb/ixgbe sources,
found the missing hw_addr restore, wrote both patches and their
changelogs, and wrote the setpci + rtcwake reproducer and the script
that captured the config space quoted above. I ran the captures and the
tests on the hardware, and I have reviewed every line of the patches.

Recovering without a suspend cycle when the device is still present
is a separate change and is not part of this series.

Changes in v2:
- Restore hw_addr after pci_enable_device_mem() and pci_set_master()
  instead of before, matching igc_io_slot_reset() and
  igb_io_slot_reset(). An enable failure no longer leaves hw_addr set
  on a disabled device, and a concurrent PTP read during runtime
  resume can no longer see all-ones and clear it again (Sashiko).
- Use WRITE_ONCE() to pair with the READ_ONCE() in the register
  accessors (Sashiko).
- Re-tested igc on the I225-V with the same procedure: link up at
  2500 Mbps after resume, DHCP lease and traffic work.
- Cc Sasha Neftin.
- Not changed: Sashiko also noted that __igc_resume() still re-attaches
  the netdev if register reads keep failing during igc_reset(). That is
  existing behaviour (without this series every resume after a detach
  ends that way), so I left it for a separate change.
- v1: https://lore.kernel.org/r/20261205113710.1833153-1-fxgsell@gmail.com

François-Xavier Gsell (2):
  igc: restore hw_addr on resume after a failed register read
  igb: restore hw_addr on resume after a failed register read

 drivers/net/ethernet/intel/igb/igb_main.c | 3 +++
 drivers/net/ethernet/intel/igc/igc_main.c | 3 +++
 2 files changed, 6 insertions(+)

-- 
2.56.1

