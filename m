Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471975;
	b=Px8d+uxrKNbDMtuDYimAnKAdXVWTIwLOyMpVayaqp0S2QwPpJtKUIBtR1fwqv+gvmBY2
	 iOGCNwmrXPAnX48ImqfBAXPPbNIqnGNtdFayoN7fuzuEqABUeOL79DwZSaSWlG2hhYxZ3
	 C9ow/gCQOpd7W6dlGmuuawYrJc02jpGQPdtA4y/b9AZOIu/aPzjv1fqQ+/YqEmNdgIn4M
	 R2T8IvwXKvHhP94tZzTq3/1HzAh52B6jB8W3q/IcXmS6pv+KXMz+v88NmXkFXdEC6odff
	 5KlxXMfF3wHb/409EShuWUDZyobt+G4pdip4kLqB2kKXdhC6DxpTi3UrLvP1dhSfdAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MRcB8w8AqFvMEskf3ow28kKDVP7U7v+OHEc3AOoN3aE=;
	b=pvf4a0w7U3s8XK8XWBb0LnEKKNVLnBGyEKcTx0uqa9SJJn/ra1wNHmUnZUcby9LwqRcD
	 yqF8JLwxM5YIMhBcZedKUbS/ooNFxZEvPMjIcy0aN16gb571YAU3X2z5m6Wt1pYp4guas
	 smhBKI9HROAdIUWtu4MeMGUmyYOeIal6CHC9zskT8zhkOp7XiZRa8qeV7VknmpjnL3CNG
	 i7uDp3onU6RNf5MgcmhueSRZBt4MkhdGhMpXf46nJmQnA8OFp7kmCy6BEdND7yL6uTeaX
	 CiMZuv8sTElNfURKr2L85LxLE0JOEX9Ci3vESCxuXuSIq8s0Jg8ZEMSvBxAsqXHzZhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HJAifh8Y;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B05606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B05606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HJAifh8Y
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so57815485a.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797471974; x=1798076774; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MRcB8w8AqFvMEskf3ow28kKDVP7U7v+OHEc3AOoN3aE=;
        b=HJAifh8YD3WMIMJl2uhh5qnOQUnhzHRF5WVUKhR0QuzyssXp4mcnrZLBMgKEPmFiMF
         G9mo5puNSRYIzVgh5lCd0rp6mtSOWBLs0Vcx4dcvJijZg4t3pfODLy4Xi9xtFKYUo3rP
         GDpO8t9mqfnS+5PweBB0f38F9fpIqLtQAw8vUqiEjbwctzZRB5g9DqUX78fd75EMeoGk
         qvnzHnHGRYoBYmjnwcE0qbVoZbz6wbD0p7F0vdBVYn8V5oWdL+WblF50m7Srt75pRMB/
         UZ92AwAWJg6qqMk8W5wpVa/D6AgWeKeyOD6RwiMufjp8oguD1Gd26/tymvIZ+it02Ej1
         vAnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471974; x=1798076774;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MRcB8w8AqFvMEskf3ow28kKDVP7U7v+OHEc3AOoN3aE=;
        b=d7+L8qMO8nh7kjXaZtrjItIm5aQ5HWsHoBHWDB814Ws7i6cDCwAgjvidmKtNpKI2B1
         ORw+xQYJHykPJ2ar9CZtDbwVDHYD6nLF5kazYVjS6e0OVF8EfWd/Ho72zEaVFsitByrK
         xpGDpDh0A5s91HwgzzBTvsD/JqB6hpcUrNTsZaCjNViTTp7el14t+F67bV4xwmWQg3/Y
         Nohix887j5mb8VBzqwigah6ALAw8GA7rHsjwj7w9pFkvg4SKvoE4mq0hqzTl3jYgyCDv
         l1vwgeLj3XLNEEYNOENbQ6dZproxEfxx9TFtA37AAf7EuPE6F0tSF+uHxfJ1v94rEZjD
         AV0Q==
X-Forwarded-Encrypted: i=1; AL+hErFlnYsUJlZuUsG59d2Hr3aJqYjLYOZYLlxs5sbP5F2rM3VWLilmmqW2A7aLO87UayOVEzAUbwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs3d6ETQg/0znS5XwAtYmw8fqJPbIpa+FWYaOmFNiI2GqgNt/E
	r+ezDTWDsvz5Piz7oUtcXTA3I2ND4FoQdKuzC9LIVtzcQ0JtcGaFOGgZcAiXXKqfiG+BUn35Gbv
	eOupPuP51/w==
X-Received: from qkjw25.prod.google.com ([2002:a05:620a:1499:b0:94d:e799:a060])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:6d5b:b0:94c:9791:fdf6
 with SMTP id af79cd13be357-94f0e979194mr37725285a.12.1797471973555; Wed, 16
 Dec 2026 17:46:13 -0800 (PST)
Date: Wed, 16 Dec 2026 20:46:12 -0500
In-Reply-To: <CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217014613.634672-1-willemb@google.com>
Subject: Re: [PATCH net] net: atlantic: drop redundant PCI state restore in atl_resume_common
From: Willem de Bruijn <willemb@google.com>
To: Joshua Warren <joshua.s.warren@gmail.com>
Cc: sukhdeeps@marvell.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 12:45:50 -0500, Joshua Warren wrote:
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
> Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")
> Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>

This patch does not apply cleanly to the current net tree. As a result,
the NIPA checks could not run. Please rebase onto the latest net and
resend as v2.

-- 
pw-bot: cr
