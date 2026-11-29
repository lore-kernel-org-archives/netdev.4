Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923773;
	b=mUBMl8dhSH6w78u8f5nXmzFX3ewRSbfCWtRM8zA5A39uVyYdynBCRpaoa84WL09n1NJT
	 4tCMdHXrHErJrlJTB27ykaNXfm3uEFqFhl1QmrD61VsOW+SNsMwuhwf4cPO+Jwp3jvkLk
	 MUTRvx2E86RDjzIBI/Gj/Yh803lYCYiBHRPNSSZXM9gDqej6wmXd7k+HUDLO6KD14WnM0
	 4UI6kswNyKhrPIS5L/8AmF1l8dfgadydyF2qGMNONmsf7tcSljVSSwq0VSb+VJ86uKWjE
	 aCI4gYAz3ufl9n6/QZwgTvgLVzVpTIrDwbEkj4S8KqWFauyrQpl/5Pm1/4EFzcAnHag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sM/MaqqxrURsg+oA7HKMOxrkdlGH0FsWrLr2k23qAUM=;
	b=rgm3ojbyT0Wl6znL+hsx/4/D8y9FP1heYm03GUQlREHGoUfO0SlwrKx7/FlpYABD7I6c
	 Mk7+FsC8ZUoqBON1lCSxIxAcxSIR8u00JLHBm6MsUcqlQPC6LZAixRxmbq3oCg1MEjQw1
	 bKW7bBvjNuymLQOo0oz8sR3MNsc0g+dVgn1fgD5sK6vG6hbK7y9S6AZmHoUXyYauI0/a8
	 uUpmMfqlD5LLwii89U3916wTEk+LuE+UGD7b7OO5/Fv3uo30DSc2Q8nYbWzAas4zbsPjJ
	 dZN/FNPtInRUxZNMPMBH9eRwgkDBwpXB326BzoqS/PdwPA4F38tiWhKc+XABP4lcmeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ZfW4akM2;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB75606A335
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB75606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ZfW4akM2
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38644aedba1so15240167eec.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 19:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795923772; x=1796528572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sM/MaqqxrURsg+oA7HKMOxrkdlGH0FsWrLr2k23qAUM=;
        b=ZfW4akM2HFu4zRKYLlzgqRH1c6gPkHDWXJUXWT3DfaM/7lFyyNA94bhUTIAOg3uSoC
         Zk9JrNeg1OIWtIHJe6P9RhKCLmjQmS9bdojepwokeUkKoF96HeUAUyLwCVkNKY/9ZUjR
         7cW2PzAmWyVfy1L02HhShrqqSbzcI6f17bGTie557qLwfOi/7n9DUNDMiU7Z5d1QzvoA
         OEA/xvdmNwdrXU0aJv0EmWyf8geid2k+Fqm0hpRUADW1ta3YJKrZPvNXezhglkJ4WgFl
         3wFwvSSbc1pMhsww5esJ9aMDymK6jGNtJPHex8nvS1tEx6SfLF0IDhDPRJkuoqLRVv1L
         vGaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923772; x=1796528572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sM/MaqqxrURsg+oA7HKMOxrkdlGH0FsWrLr2k23qAUM=;
        b=fMQn9WNKVckvt6/s1VpNT9ug64DAKrz9C/VSVE8S2H9v0WpzjjW6ico41I07aihhCE
         VV5BwdJCVE0cp9rqXBsVJfoTPqFwxxKNBmYxN2RCXQonfAsmlG10I0rYY/mDoeGyK5Sq
         vjtAHGtqFH0VegHA/tZdGvafNH/+F73CXAC1hHOWd+R7mKrbdGl/qeI6jAuSPfo3t3tS
         43kUsYRrLzO1yilcmX5m/NzWtpdtMWVGYn4vNC8Mvd8HnLfRTDTfhwujw2/kx6hQZmX1
         MX3bjp0vBXd5NA3a0nhCsM3JCN5fYBcFW2apls3mWGo6soKCnebon70Gfpch5Elq42cZ
         VoKQ==
X-Forwarded-Encrypted: i=1; AL+hErGg+Pn8NVkkgHkzDgh7oTaKZ4HKX5KaT9VLt1JFRwJZyxVb9sAKCU0Eapk8a+Hyo350mViiLHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z85V/APmLQa/Vd9AVkk27u6GzaIC1ihqIduEKSQW7Cl9dZ4dwp5
	TBm6Ee3Rvsy3vvGE9l/Ahpnp6y4IyZykVeTXDiDV0OiDbtLEpEXO3weA7rAdE8XzNYI=
X-Gm-Gg: AZFdTZeMGNCG1wWtSPsJJhNMxsfdrfxRZwT51jdxJrKXMapaIaa3I3DwS2Z/LcHwi6Z
	crUBEWieKYFtzk2KabP6NCSQVW50zPvfRsQv1/R7BUwIGnCfmyQ6P/0LQ6mt94nm8cDVNtK8Gw5
	SXjgxMnSbxJV94WzF0RzVm8zeMnZMzbXD5ywEPt9iTEs5aCySaHq8OVjKBPoL2GAz3UxVdlPUJU
	nWr77laBchqbzhHjCUdDjPGGqG8SDspP+NT4rDZQNq4DVDzlrdyEtvnPVPPVh/4RwlGfiwKNztG
	s+/gjKldvgyfnjdYkcKv8oWzmhBGcAmK+V/fWeMJPqsHRiV9nY8uYwJN34aMerCka/9NTf/JAz3
	69Xm5UOrQMdyaNEe+gbBucXE5+BiC7re+qToppZSs/lRE0GokrnDA4cai1goyemLk88F1oQHgkh
	NULKFlAhWlLLG3jHgQg97IyGlHJekQw7AcFE/2ISDEJaGDdfD6puCPjW7uRJEsaQS6IAl51jnyh
	LFCUCpU19YJEDgAWgcqh8iCJJo7SOl0W4cmYQsZIXKpnNoY2yRlHgpJRTpEmthOXv4gzu85ml9g
	B8cZYuVUGNMF9k7yj3SuQ5+J8p3d8wvJMuOONekftiE3C8wtNZj56vLu+tn+OA68VMinb1/xFib
	dfQ+FxtGGtCpRcUsh5yilYGg1qII=
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17650999eec.4.1795923772428;
        Sat, 28 Nov 2026 19:42:52 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm72562695eec.25.2026.11.28.19.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:42:51 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	horms@kernel.org
Subject: Re: [PATCH net-next v3 12/12] selftests: net: add amt_gw_v6.sh for the IPv6 netlink attributes
Date: Sun, 29 Nov 2026 03:42:50 +0000
Message-ID: <20261129034250.1826200-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179585932383.3135.977907655234165301@kernel.org>
References: <20261127094703.3025517-13-omar@blockcast.net> <179585932383.3135.977907655234165301@kernel.org>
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

On Sat, 28 Nov 2026 09:48:43 +0000, netdev-bot+sashiko@kernel.org wrote:
> Could this check report a regression in amt_fill_info() as a skip?

Yes. With the exact-length policy, a probe link that was created means
the kernel got IFLA_AMT_DISCOVERY_IP6, so a readback without a colon
could also be amt_fill_info() dropping the attribute, and the script
would skip before test_v6_gateway_roundtrip() could fail on it.

v4 skips only on what an iproute2 that truncates the literal gives,
32.1.13.184 for 2001:db8:a::2. Any other readback that is not an IPv6
address is a FAIL, naming the readback. The nodad comment and the
header's list of what is not covered are corrected as well.

-- 
Omar
