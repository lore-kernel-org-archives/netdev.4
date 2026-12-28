Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459417;
	b=fpSSd7vXL6GiPbIc0U93wfgfAc6soSomy6udQG5sY5CeX2xgOC4mJ2/NSvQYuxmms2OM
	 ubZjFuIDR65ZDFvGD66B2jM56HHB0HN4OSnt/yDvkoldV/mytX7083H/0+2Ja8N0J1he5
	 g4eb0GMRo5mfT+60acsD00XN1bq2Y7fI6S07HXMzlToP19wtTD9b1b4DCDPqpw9i3UAW/
	 aQcX5ejRH4TYGsQXPLUbAG06ICXGV3FgJg6j7xdMS3WH9T+fTfTcSPEXUu5AIazaNXGIk
	 uke/W/tnYhtXXv9uem+UrxqPfUjY6WPMkF3ebKaAkM5K/x6JNSOTKvvN5SB90RulR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7hiwRGwjKMHe53hIiVugDto3giOuxVJr0L75eTukKSg=;
	b=z05f7l7tqW5iARlHqydPpoOPXjXXumWzcdpUzbQcjAeFZzhwSIoH/E11OWfqfpwHn6zZ
	 2n5Ncb4a3zDwlOO3PMXzHrdnkSSrqwIqEjHXHX1hvwJKTvJVSLcLYYV66LaC+q9XfWogh
	 BSI54NTGvN6PPst6oKZ7TD4GFdFXyn2Yh+dCBXVlSppvnqfF9f/ixdJb0pjVPk6/5iWjA
	 6hxTL34IEbX2NDjQ6g7Zmuo07miO9Nz3yMc3kMWtj9Lrkm9m8HNx8821co169MZcqFFhi
	 kqhiPIRh7075lVFTMLLYNTo04ruultGIeQKfrHYOPDwx6fluTRIgdzy0g4ePI/EdCtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyvAyDPX;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A8A606A697
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A8A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyvAyDPX
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f79ad9e321so29361215ad.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 04:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459416; x=1799064216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hiwRGwjKMHe53hIiVugDto3giOuxVJr0L75eTukKSg=;
        b=TyvAyDPXcuoq4f/jDu8UrwUfRZqaPoqJoM/PdePrVXJ6phDFhrwz4RuPJ/j6NKiuaa
         uSpw9uDKppYCG4zpUpKz2DvH8PPhUZAi2vAIS1srVRrVg8qb7FjEoaTsWYJAWcnhV241
         EJB1MsrGaSizoDDhT9k0+o8a3mwZNlNrxs0jekYfd7PISnMnSzF+7cIEjsL3RzIrqhja
         knVoeh9NANggarfKNVKzfftwenZ6U4JP949yqjfjz+UAtZB5Mc2u4rPvhfAEP1atmSNb
         Xy5OzG0bu1YU+nqceHTmClV8fiUYlS4F+KZ4SLbLvbHYSHt8sIonCvpTG+K6/elIFE7p
         lwng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459416; x=1799064216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7hiwRGwjKMHe53hIiVugDto3giOuxVJr0L75eTukKSg=;
        b=oh3mpyCar8FTAHKps+EX4gmfyB9CK/jbqYRED8zNE1sOMSs/a2pmlvP3iBeBuROd0V
         YLn6Glvb64l1NgdXov0SyAqLelBeLnXKI5/te0Tq7JzJSHJnhr/XVydurS+Mg0ARZDap
         SFBHch3F9i7w5+h2rlrP6GgO4vOh4LUzNfbzXS18L7DxRIycz/OYJER45PFLfOaZ5oEk
         fzOhasumr8ECRL3oQmleCYdhIdBMObWZ3zRLqHVajJUvFsWUdnb6Fg5WykHdJ01uDfUZ
         +0e/TfkjSblFZIR29YCvq+quhWcojcR2n9k9jdotf/I8bP2qXwSUmN8pkumReMDAH3zO
         eOuQ==
X-Forwarded-Encrypted: i=1; AL+hErHXL7nI5003YOD+vkn4/bJNWSdHNeKeuPDu7+efxq5R+A7/Nz6Zx6JFx/ibW7lIBr5zvMLuAbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkA/sN3YZoMYhsHkuPaPO5lhM1L2tybvX0mTX7s9YXmfSUP9/i
	nariLNpD24nf7yhX1rB0ETVYQPmgITbmm26Jb8Roj7VxEEzvIlslAJ3K
X-Gm-Gg: AZFdTZfwY+MrWUljmN+cCGe5mwelipuOkVVubhJiPB7X5YUtMxS0pp2PCPh9e87lTtX
	Plnv8RGUnNiataNQMbM9KvlkaAuM39Dh83LoiuRqahdBCIRXIrruj8kABKdZfPXvruOzruQqskR
	R6mGxTz7eeQw1a14NwE6+GlyaJwqlybniK2DjGrtiN6fd/KogLGTaasgQAJ9BV9U+oSg+CeHKzk
	gbqBCklOmxh/v0K/srnaWZEsqLl/1RICpiYgU1vphuYo0KrRm5rzg0IdPMvVIxLrwC+tY8Fz3hF
	VFdQKUAMpu++z0O+nI1ZZvvpYQWHMNIpkmWJrZDRoi69R7K+Ww/DjJ+T8HwvnGTO7XMF5n6Xe9k
	X758WdAkWT15gS1tD41/Eydbth0HCMA6p3jh1nvcNL4lBZkO1/KVxPdV6v0l6327amXqWpaChru
	qmCOTKz8bm2KMrO7uodpwFuP6cOrD5fGOELgDQkDBiTZa/7N7ME7ThoaE2688tnrYyZ1YOsKtxl
	lD3xx5gJo0b8TCqFSKXpRL5WwzZQZozh2C4MRgcvXwEKhsGZ4XBsnGtIkH+oXd/H3AqZzTpYA+5
	iGVi1TNuT0XnJrNYnnYVn67Xj3Ab8iPrYLPHGlYCX2woOubDcsToKdA0qAyQoFMC
X-Received: by 2002:a17:902:d2d2:b0:2ed:379:158d with SMTP id d9443c01a7336-2f77210e230mr171068485ad.9.1798459415517;
        Mon, 28 Dec 2026 04:03:35 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dcd3sm182185275ad.11.2026.12.28.04.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:03:35 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: V Sowbaranic Raj <industriessnic@gmail.com>
Cc: kuba@kernel.org,
	jiri@resnulli.us,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	syzbot+8fb4b0e16d738d3e9dd8@syzkaller.appspotmail.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net] netdevsim: fix deadlock in nsim_dev_health_break_write()
Date: Mon, 28 Dec 2026 12:03:10 +0000
Message-ID: <20261228120310.909375-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227175736.14720-1-industriessnic@gmail.com>
References: <20261227175736.14720-1-industriessnic@gmail.com>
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

On Sun, Dec 27, 2026 at 05:57:36PM +0000, V Sowbaranic Raj wrote:
> nsim_dev_health_break_write() runs with an active debugfs file reference
> held by full_proxy_write() and calls devlink_health_report(), which
> acquires devlink->lock for auto_dump and auto_recover. Concurrently,
> nsim_dev_health_exit() is called with devlink->lock already held (e.g.
> from devlink_reload() or nsim_drv_remove()) and blocks in
> debugfs_remove_recursive() waiting for active debugfs users to drain,
> causing an AB-BA deadlock.

I reproduced this independently on net (38541e1876, arm64 QEMU, KASAN +
lockdep + hung-task detection, CONFIG_NETDEVSIM=y):

  echo "1 1" > /sys/bus/netdevsim/new_device
  # two loops writing to the debugfs break file for 60s:
  while ...; do echo boom > /sys/kernel/debug/netdevsim/netdevsim1/health/break_health; done &
  while ...; do echo boom > ... ; done &
  # one loop reloading the device for 60s:
  while ...; do devlink dev reload netdevsim/netdevsim1; done

Unpatched, the reload loop completes 0 iterations and hangs within
seconds. The hung-task detector confirms the exact AB-BA you describe:

  locks held by devlink/67: ... &devlink->lock_key ... &sb->s_type->i_mutex_key#9/2
  INFO: task devlink:67 blocked for more than 30 seconds.
   wait_for_completion
   remove_one
   __simple_recursive_removal
   simple_recursive_removal
   debugfs_remove
   nsim_dev_health_exit
   nsim_dev_reload_destroy
   nsim_dev_reload_down
   devlink_reload
  INFO: task sh:57 is blocked on a mutex likely owned by task devlink:67.
   mutex_lock_nested
   devl_lock
   devlink_health_report
   nsim_dev_health_break_write

i.e. devlink dev reload holds devlink->lock and blocks in
debugfs_remove_recursive() waiting for the break_health writer to
finish, while that writer blocks trying to take the same devlink->lock
inside devlink_health_report() -- exactly the deadlock in the
description, not just a theoretical lockdep complaint.

With the patch applied, the same 60-second window completes 283 reload
iterations with no task left in D state and no hung-task warning.

I did not check the interaction with devlink_reload() paths other than
nsim_dev_reload_down(), and did not run allmodconfig/allyesconfig.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>
