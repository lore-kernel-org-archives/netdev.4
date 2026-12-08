Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747440;
	b=mePwQ9AQWcwzMYppMNpuU3q/FTsoihHbNaXx/VzQQeyqdtzhejeACjYLxaSaKdoWy+ie
	 P4cHvkTUJNhgMoKA7W1exMVWJ5eEHMltdQw5seX56xSPFCSIi0cUHkMNAkXw4sG5d8wNh
	 +0dwP18W8mV0+I6r6GLPSvvP/DnzBwvxVRvG9oF+kUHDAbefbYt1Xf8L8578xPGuwmw9y
	 h40Kq5QQKT3xObrPQAIiXfjzBOY3lewaS1Cs82GNMGm54hJqZQuOCX6/uCmuL/s8Jef8h
	 HzEvmGBhj9L6vngm6J1QwuY6aFga72RAruTfEVKHQNfZ5LnjhQIsrscDpODvs9FowwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EgVDp8EWzknSeoQbfG4kRApxgotZ5CqXRqwV9RCtTEc=;
	b=KbEKUmKWbi3fewz1veQrhdkE5tGdQL0uBv+ByFQSir4HSkQaiZEcPUIjFRqe7Iwx30r0
	 X4g3yO2MpI6MQAnbNIxHOZVVHdhGblCeYJjERwSsMie97jEHqGF1KoaRUkyToXidOhaAf
	 /otssiSFTFyo9sOndbRbgMJyxM23g80ixn8j/KEoRxy1wIUMZMMZ1g1dkp6+KlUGE4x09
	 e4P3hV01WTiGXEZ+vtlmD8qcBLpEC/hJc/rbaWK+JPnRGHNsghrNJobtjWvHiEBXR14ei
	 MnJiFWwrSvdc8rlfaKzpM3aPOYQAzYibIyFsSD4ZW+2G8V6h0f5aE/7LcUczqxJoCXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDxnlI46;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3A7606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3A7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDxnlI46
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0481b35c9so345835ad.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747440; x=1797352240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgVDp8EWzknSeoQbfG4kRApxgotZ5CqXRqwV9RCtTEc=;
        b=BDxnlI46UweqtMr2hn2zSFCoj7zilijf4Ruw41Twp6FYsmc64ALtIRTZQwXPtiJCts
         V9gYB+3bzdyaXaWUjDObqi15MXLb8GDiiruagAQmL7/TkawjerJsC3VrQ8AzTNJQRXbk
         yNjv+v50AVGwlc0izCozKevbqFyDLdRsT62m3ZCEXVwWoGF7KuHs1p9UoVNa1Pa5Tzyv
         rzJWBva+n0d1ghRrcAMUjy2eUScE+sgrmlEd/Sym/F/R2FGmTcieOj22tSoy+AGMM9mu
         M2XzqKzkjoKiX3tHXAROWscK4+e+iC+eFboW31Fa68qwaHC8G+t3WhaoAHsIYp0lg96r
         Gnww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747440; x=1797352240;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgVDp8EWzknSeoQbfG4kRApxgotZ5CqXRqwV9RCtTEc=;
        b=yBMKj5GMmDok2yvfHWC392I2Z+kSP2flrXubOCqwnDF1U9Vr9XmHwsuckqsPDX6zMX
         fMmpo53IGssGqk1yE93GKXi2QbAG8JLNM7O12z6PI8xynISEwm5r38FtlSq/C/FkyDaf
         fWUX6n9p1/hz62EZDlteNqp+IknVDKJWC/LitAsznylIB4NyTWmwSe41YFK083tcBxVw
         /2Xg5JjEOAjF3m54ngKgJoNRTCMYB2vzWj+0kSSxES2KXrFA+vtW6nz2eV16OE2+mKvL
         EVjmwOe7yiKyBlbWzQpHijb32N9AjpQtnwoT840bNKrD9hidq8s4wZ4KS0+HQZIzj+rq
         pr+Q==
X-Forwarded-Encrypted: i=1; AL+hErG9IUUq4ZdkQp2WpwUECuXvUmvVBn88IywAkLqjIOLBGyV1RGvl0BBK50DMxYQd/un8FhAoEoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2dwh4y+lFEn2axXbZ7rv6Ct81jHLS0ys8QjQq+19QuM0KRwuf
	YeaZayweayQXHw8AepOADcQotGp+cF8k6NWjwfANnzrTYjngcxbEBgEp
X-Gm-Gg: AZFdTZdrGAaZy941g44KF3+kVuOpuYBdfX6/AogVzTVYiqrvIodPjSeRFcNHaJ53V1X
	4J2muHn0+xD+9l6L9Mo9FiOdLFl1jWP14HYOWaCCw/5t3SGzeQt3AcMnzc4LiP01pRGdDKVsZFO
	YKAoasJikGWoC8OyRQ+t6lvxZtol3/bIkLpfA1VrQBb0sMbwVf490fZzkFhDWL/Wvujf4HMuDxY
	DDgmB8LQGNjRRr67H5xParaLU8LVXEnv9zVWI5tamNMPIV1cUoxGX3KEGybinKkpSS7lfRwZA5q
	TYeZ8adJ5ReiAa0Ya9Amg97u/wfX7OjFv7iMIdEUTIEdk2/gdiTBCPKNGAwSNMrWvqxMjndt3Gt
	4QiQWXkqxVBiRfB9DO5/TBpPwZd4GN6of5MLeMO0P1qU0Toi/n7vfHnzDUZ0kmlqtEyw5B9iG9S
	gkdVe+KCP+1GP69hg14GbI77QDwyZJ/zD/Ka4CPoByDsmpbyvHKlBXrStJ2aiwKFX9qiksx3V1r
	+8qFCF9I7DeiLqrcgIC9Uf5PUZyvvsM3nyl4/CLD0QhNDZ+ybEwj0xBL/GNaC6W5piADH8bQjEc
	e0XnrgoSgwezcmyqwZ2J4JgHhrVnYJJoVbAANxnKWBS3sBSO+DzlZYetbFj+Z7JdswH3Zg==
X-Received: by 2002:a17:902:fc8e:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f1ba12a68amr129741295ad.38.1796747439554;
        Tue, 08 Dec 2026 08:30:39 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm71757785ad.25.2026.12.08.08.30.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:30:39 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net 1/2] net: sfp: disable state-machine work before releasing GPIOs
Date: Wed,  9 Dec 2026 00:30:15 +0800
Message-ID: <179674735839.43880.9481181857912859613.sfp-reply@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <324704b9-57bc-4166-8e8b-45cd03ac7db2@lunn.ch>
References: <20261208040011.12500-1-enderaoelyther@gmail.com> <20261208040011.12500-2-enderaoelyther@gmail.com> <324704b9-57bc-4166-8e8b-45cd03ac7db2@lunn.ch>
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

Fair point — hitting the probe unwind or unbind windows without delay
and fault-injection hooks is unlikely in practice, and pre-v6.10 trees
lack disable_delayed_work_sync() anyway.

I'll wait for the 24h cooldown and any further feedback. Then repost for
net-next without the Fixes and Cc: stable tags.

Thanks,
Zhao
