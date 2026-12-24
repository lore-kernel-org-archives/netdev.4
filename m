Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105950;
	b=0tOZZJuPRYXoPpmEf9YcmjIsgJ187NwreLO6xt0rs7aGVEIA1XG3wlfnRxFUMQ8Ac8IG
	 +aZhnWaSMxo5h+S283cqD3jFgVneQG57iuPTbvVY0TogOWonunBrCuzMWgXt1OBqXMUn7
	 y9/ZjymMZ6LIGd87HjAGFUfTTOp69t/ySqMq9BkwF9MGftG9cqPLk08V6KvRUbF4htRjD
	 mIbtL0YCO/z2mbSJXiVUk76nW4Ruo3mDgH88o1J97AO/VLLvVyqsiPSXLc2h5wk1ndrMz
	 2FSYf7yx6fc8H1PpmIUwj2nCuGLsg7QDFfnRnw2pdwVth3uoNNRGxfwDV7OiNiIlNNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=stbnCi2ku+fw4jUbLL06z41rtzYOP2K3M1+pAjpHPeg=;
	b=L+N493I7qZ6YTHRtHaibK5TetGK6Y55nBPjzqp+EEt6Zjpd1F56uUbbf1HdPT3q9zkTN
	 06d47OsWpztmcQ4V2sDAbunc7vix5Cpq4yM5xTl0rj/q5vk0cDnmyaAqFaDjZ0c5Qf9z3
	 7pQFqJsY3ImKhROud301/1/83dninUlIf03MOnOcFkxHf3iBHcgyd12qTl9bGb2eDG+bM
	 aThe2q91odaIyIhFayblDlREFutxZUXdsOvD9ekBD5m8S8RW1v3yz5JyaimR5OlwhhC0D
	 /2/zgS4f5Oz4ekGHKINrWtEnWkl8BHLwwiXB04Wh1sC7Qrkc7GUzqNn8olyMU4TmUqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smartx.com;
	spf=pass smtp.mailfrom=smartx.com;
	dkim=pass header.d=smartx-com.20260707.gappssmtp.com header.i=@smartx-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nKz70ojV;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322D8606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 09:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 322D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=smartx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smartx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smartx-com.20260707.gappssmtp.com header.i=@smartx-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nKz70ojV
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7607efdb3so24086765ad.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smartx-com.20260707.gappssmtp.com; s=20260707; t=1798105948; x=1798710748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stbnCi2ku+fw4jUbLL06z41rtzYOP2K3M1+pAjpHPeg=;
        b=nKz70ojVpHS8ZBfuG4JMnQq/4KtG3BNYCXIN7zB8VijvcO9Q3LVmmYajKiyTAE8Qhh
         2rSlasIFxamLV5Qmy4iA44c3OzFZi+Lpx3YUDd382TiTdPvT27GAxHhbkV7L8Tyof1Kl
         H+S009ARKkj5i7RdlpmbYb3btAUOQyMym9gHCISPRvAtSh1LjiDmh8+iSy7aani8TTKq
         P52EEMJgzONVVzCPP9t2NQvrZ0b8d2ugoXkFtkfA9QRRAi9e8Xds5pYAmwX0AqcvtLuN
         Du9ttymdth+79Wsrs15Gk+UYZ8NSCMUmpqibtE4gx/H1mHvN+PXG5/Zkr6aaqf8rNMKh
         wxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105948; x=1798710748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=stbnCi2ku+fw4jUbLL06z41rtzYOP2K3M1+pAjpHPeg=;
        b=od/djzzCBqDPteEJq/ujJEkohsHUiVfcfJPioSVpnfNgr0h4u/uFCy6Ajz0p3QgD1l
         RDRJ7M23NsXEPu8sWyAU2a2ajDyciXKboPKI+FUCtOdkEJR6HvADyfCFXmIqheIPA1rz
         rh7qW7GI/EgNRs7MNcFzKz4FPsSs1+VuupOOlvBeKgUvJaHKjNdhev8kAQKXEA+RXQ6T
         e3ZlGXwnTsaPK+mJjCWW5ocjt2KhkxWpWqTCKEQqdHDEKMYO6HpfRxeqCGF9wc7ltiYT
         LJvYg2LY5ApEojL/U46JoMvfLhwoNQhfIpkj5CRnBioKhNB7DmO7R7yv03SQFziVZpVQ
         9IEw==
X-Gm-Message-State: AB4q+uH++Xx7tRlGgJuFcjoLdSB/EMhrj05qeoaY5Ql5WCyCqjOtKkgV
	mvw/O3hpE9SLER5Qd39OlnJJ1Q0xGVXnKb13bz0z8RrQALdwAmMvyy+Rom+jF1Vlk0bKjw07ETI
	qgOSqgkFvLDq3QmF8RAj6sOqGHfUHSBL1z0ylGTMVc1x5+CYdgXk8SgHaxeqzix8E0uaXlPZY
X-Gm-Gg: AZFdTZc7Eh4hBTIjdBJj4Qacem//C04CMy6fTDXEqpl3VEVgvJgk+l9m4Rv1TLJnvfI
	KBfyV59BGAWqdUHy9AbSR/iWzEpv/2r+4VGmvhHLXqmZo5bsa7OLLDJrBPGF0M0rQFosSwXpLU2
	zTgzPQ74TTs+M945/zK8if8Nh23d27txbS1azFeV+5r+pIliL+L0ooJ8LPc8KFKjzR9VDE1XIHG
	5E8LLB5lpC9tvh4K9Ge7eJNMVt06K2GE8+J5n/B3ZUjfpIo7jZJWLU7VAdkRyaKONBou469eIy+
	0ze99l/Hs3fV45f0w1L70wASPC1qWxsEOGEkzu+xBM7ir0iHlznkc5cUBAHkzUReYee/rIHVsjf
	3yIZCgaeEWDDtEp22wrF98hDNAdLC2v3ls+NllKHd82Bgtb/0zqB+Vn3+p87eoAkRPavSdDmNXr
	YLkL55evxptN4ks6yaoGYR02RPwhMz9ry4ZbKdx+VvSdUOQqFO1zVT7Ydk6AtshCeuspJVZ4/CS
	hbnJUXAzjFRJYMaFnUbs1dxFKU31Mtf50KrZ+5qZ9YXm3NVBIwtsI+ZKH+UxShV7jDms7hIPNQm
	NQ0Kyt2tRf0FzoXtkhk4uYCICyLngcooHP7Yb36rdyrGMpOnKlBBOgTIXY+i
X-Received: by 2002:a17:903:948:b0:2ef:f645:da1f with SMTP id d9443c01a7336-2f7722fd506mr73348805ad.14.1798105948029;
        Thu, 24 Dec 2026 01:52:28 -0800 (PST)
Received: from localhost.localdomain ([103.26.8.217])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm98916705ad.58.2026.12.24.01.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:52:27 -0800 (PST)
From: Wang Zhan <wang.zhan@smartx.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>
Cc: Wang Zhan <wang.zhan@smartx.com>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	willemb@google.com,
	ogerlitz@mellanox.com,
	idos@mellanox.com
Subject: Re: [PATCH net 2/4] net-sysfs: check netif_device_present() in tx_maxrate_store()
Date: Thu, 24 Dec 2026 17:51:30 +0800
Message-ID: <20261224095130.3494102-1-wang.zhan@smartx.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222163753.84577-3-kuba@kernel.org>
References: <20261222163753.84577-1-kuba@kernel.org> <20261222163753.84577-3-kuba@kernel.org>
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

I can reproduce the problem on CX4 Lx, and the fix looks correct. Concurrent
tx_maxrate writes during an eswitch mode switch crash in mlx5e_set_tx_maxrate
without this patch, and no longer crash with it.

Reviewed-by: Wang Zhan <wang.zhan@smartx.com>
Tested-by: Wang Zhan <wang.zhan@smartx.com>

One separate pre-existing ice issue (not a blocker): ice reset does not hold
RTNL across its teardown, and frees ADQ channel VSIs before
netif_device_detach(), so tx_maxrate_store() can pass
netif_device_present() and call ice_set_tx_maxrate() with a freed ch_vsi
still referenced by tc_map_vsi[]:

  ice_prepare_for_reset()
    ice_remove_q_channels()               (TC_MQPRIO, non-PFR reset)
      ice_vsi_delete()
        ice_vsi_free()                    <- frees ch_vsi
    netif_device_detach()                 <- after the free

Found by an internal Sashiko review; not tested (no ice hardware).
