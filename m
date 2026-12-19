Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694454;
	b=z65WarY0uQq5NGA6V5CiK9MVhjWNp4GTb8D6sr888tPJlyDpdbFfltwLtYsnxnDNg5c8
	 kHypkpq4WQziS/kUyT02hRoEWLtUCwlW9hHIEaeih6unkbpERwO7oEYh4d3cxYHF9FGSh
	 yGzTrIX7KDUNFwNlQOWJSerSyLbhuNrisdToNqLIAEcHrGHf3hXkjOaLuCikQjMoWFL1n
	 ss9yZnthmu5sM1iK54fNQilIg0fw1O02vLGMCYGe1/USSfv7PkV7xvXjW9fL+qeGEo6tr
	 1IHwHXOeEM5MalI0M51o2QdiXxG+uj+RCIirBBECizH7B2PdkQP3TCoMY65Q5x+RPJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oFBt78pxHeimKIvmckQ0zFTAHo95iWTd/amLStE2BT8=;
	b=d4XkxqZJNAbkNlH1R1Cq/R0l7EpaXk/sPXdq+/iLZesPBP7GOmdOKt77XxIXdfJH+yYf
	 SyFDAevv6f3JEzvgl2JMyEHxxmbaOenMPyHK6lkiw0kuHcl3Sr+B2xUNyamDfyvQ2y7Rx
	 Mb3xfGzZ5H0wG0r//D6OcagqHC0ZTgrsjmXE1WNtf46xABWyj9NSdIityWMI8wnxWPFCs
	 sjyBzp8cZrscIxb8SUGIPMMeit/XwA+smchgfw2YjKRqyngVBK7SnvuUw9kBEzGfaiKVn
	 HQmKzpHMuhonYs6e6VUGuLohHMrbwNTAJVQJKdTUJf5Cyv8wYk7JVYgaJvt+JWHVTIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="lWJdIh/d";
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192C2606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192C2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lWJdIh/d
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9247a0375b4so3560966d6.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797694453; x=1798299253; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oFBt78pxHeimKIvmckQ0zFTAHo95iWTd/amLStE2BT8=;
        b=lWJdIh/djcT00tFIGZEt/55yX2rdVj2KX3eI0WnHDQIIe48ijKmoBBKrkre9cOyMef
         HoUYbpYV9FOESmEE+FxzAJ2hL/cEFDBuOLG9wZj6DbOMjNua55VZBAjagggokCkwX2ey
         cLIpobpNluaGDIOdYjHqcYV2b1jAZTC8pJzm37lV+8GWGr3QBd87256ZHdOka8KI1Dte
         YWgMbbu82BaFD/Ya/pCBujCpimERC1bAGWT5xblTadwSyDD6ghhP3yIYpgd/M7UYEFJt
         NE2lPfE3hxeVmSP3CDqL+MuKgmcqmZ+P1WBTYcfNPOk8Cn5ONV/faHxjozKe12rO1dzk
         2kaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797694453; x=1798299253;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oFBt78pxHeimKIvmckQ0zFTAHo95iWTd/amLStE2BT8=;
        b=PW2k3bpF+d4Da5kObdC8RUBlT5aZYHoFIXad4l6NmHmyiUhs6SC1pALgdZa4IBU/Gt
         FYRvOfaxHKGVZMBRzJ52R3L6IXhiIrne62F6N7cr+YdWDsTI50pgtxhYo7pwGNazTQdb
         G66CR7nqqWQv1If9N18jdVtx/naya+jqsQ1j01VrNDu721DpAb5+S3xDnQW3ExYJ1Cej
         J689ehDkEP9uOoFCUQALe3z+vVYPXNY/RR3Q7NxnxC2HhhQCHHZeUwNXpewFY5i+lgQ9
         BF7NPOT0zLxJCaraeudm34L1vm3Dvh38sf9NDIMtKwKMzgSclV91B7uKV3uAMkybWEjc
         ib9Q==
X-Forwarded-Encrypted: i=1; AL+hErGOfzIHjSb1ggWWmQpC/jLSKfC5LczDF9nRBwlFmJwi8DVO4CMrXrrB5myovX2VEo/wGWErBNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVgtMqxS0svzYV4vDwZ12Y/oUwAiz5sppQaxdM1snDU4ktiJgL
	06yAEPIEouug2+iQOtCP8atI1hY5Eydo+3kPx7yNtwIECGX+sUTKgIRdkAXOIrBfC6J8BRMyPtQ
	d2ASHG5Pj9A==
X-Received: from qvoa1.prod.google.com ([2002:a0c:e901:0:b0:921:ee59:2c4c])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:850a:10b0:924:72d7:e0fa
 with SMTP id 6a1803df08f44-92472d7e265mr19873386d6.31.1797694452798; Sat, 19
 Dec 2026 07:34:12 -0800 (PST)
Date: Sat, 19 Dec 2026 10:34:12 -0500
In-Reply-To: <CADjP6_BWD0opw9QBK3hANUUzkTG+cvOMJW-LA_FTGGZZiSyRfQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CADjP6_BWD0opw9QBK3hANUUzkTG+cvOMJW-LA_FTGGZZiSyRfQ@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219153412.671056-1-willemb@google.com>
Subject: Re: [PATCH net v2] net: atlantic: drop redundant PCI state restore in atl_resume_common
From: Willem de Bruijn <willemb@google.com>
To: Joshua Warren <joshua.s.warren@gmail.com>
Cc: sukhdeeps@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 13:04:00 +0000, Joshua Warren wrote:
> aq_pm_ops uses generic dev_pm_ops callbacks and relies on the PCI PM core
> to save and restore PCI configuration space and power state across sleep.
> aq_suspend_common() never calls pci_save_state(), yet atl_resume_common()
> unconditionally calls pci_set_power_state(pdev, PCI_D0) and
> pci_restore_state(pdev).
>
> If system suspend aborts after dpm_suspend_start() and before
> dpm_suspend_noirq() (for example on an early wakeup event, another device
> failing suspend, or pm_test=devices), pci_pm_suspend_noirq() never runs
> and pci_save_state() has never populated pdev->saved_config_space. Because
> pci_restore_state() does not check dev->state_saved, atl_resume_common()
> overwrites PCI_COMMAND (clearing PCI_COMMAND_MEMORY and
> PCI_COMMAND_MASTER) and the BARs with zeroes before pci_restore_msi_state()
> sets DisINTx+, leaving PCI_COMMAND at 0x0400.
>
> The immediately following aq_nic_init() -> hw_atl2_utils_soft_reset() then
> writes HW_ATL2_MCP_HOST_REQ_INT_CLR_ADR (BAR0 + 0x0f08) to a
> memory-disabled endpoint, triggering an AER Unsupported Request, 0xffffffff
> MMIO reads, "atlantic: Boot code hanged", a WARN in aq_a2_fw_deinit(), and
> a -ETIMEDOUT (-110) resume failure that leaves the NIC unusable until
> driver reload and PCI reset.
>
> On normal resume, thaw, and restore, the PCI PM core already restores D0
> and saved config space in pci_pm_resume_noirq(), pci_pm_thaw_noirq(), and
> pci_pm_restore_noirq() (and guards the error path in pci_pm_resume() and
> pci_pm_restore() with pci_dev->state_saved). Drop the redundant calls from
> atl_resume_common().
>
> This issue was observed in production on an Apple M5 Max MacBook Pro
> running Linux with a CalDigit Connect 10G Thunderbolt-to-10GbE adapter
> driven by atlantic, where it reproduced on every sleep cycle. The fix
> was tested on the same hardware and resolves the resume failure.
>
> Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")
> Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>

This patch does not apply cleanly to the current net tree. As a result,
the NIPA checks could not run. Please rebase onto the latest net and
resend as v3.

-- 
pw-bot: cr
