Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020875;
	b=TtAz5UNpuCrwXfDNnF2ExG2sI+EoW+74CDA24g5d+Or8Fi2D5dG4xcBg4oJfwHHXCaaa
	 pVX0HOJc/fTnhSEt2Hh1LQFsvMQQqtp3cuyKg90GRJooA+tycf/ducR+GKzbh40M+89wD
	 pvAtaGlqoSriAONNEcDShLsu2FM7VgX3Z4WMoTfeRdO7Fu93ebg7zv/tPqyBoBVibH6Ay
	 WuUaQuz2OdCTwMzxkqxsYpQxe/irgy+SKr/TpPf1TL/Pw3YyDHzxmBGFmgR4QvPmC98j0
	 PbHuG5uoAa6JRftwG2+4EOYeLCKaOf2Ozodnfm3KhPB8naW5Y7g/hBPtq7FypbLIIrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a94CZ35/XuSIHGREg7b/n8FjdjNlZ5kutCkPmV8JDl4=;
	b=W/LUGPqIsc4z512z4aQTuChE29vUoLKuWfJI0pU5ND9cPeq1HJ9rVbGeD2QOGeyxk1gK
	 UhlKhgjhwGd7ePdEpbiyyYyE5/gPnMFEI8vDuwR7ZnBpfP8ZypgHKVTONyYNEOcO64yyC
	 Kc/OL0f7HpMX6ObvN2yLi8cHNSy+jw4num+r45B65E4q5w4ln4y6Mz4wuxKaa3im9Lt3v
	 722IQViL0uKT4Hj9aTpNmPAHxVN5wkFumLGgRhE+tAIf2v6qmR+AU7bdII/SNy/aA6fKu
	 fi/xfm1ch3VYA2Ofko40tBExjAn8ze3EyUcfcibWJnHSNGVvLzwAvQ8cW/X65nZnr0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=mOhQ4sIZ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25FC606A329
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 06:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25FC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=mOhQ4sIZ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386c71feeeaso7008715eec.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 22:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020874; x=1796625674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a94CZ35/XuSIHGREg7b/n8FjdjNlZ5kutCkPmV8JDl4=;
        b=mOhQ4sIZlVivt3svlCbt2YgC8UTIz+3TMaOVJdxubRZ9B17Fkryo3o8fZNGQk6euFv
         ZC/knylnONBnazI7oJhBSQoUia5deV9tr5oRIg3iT6RZ3bYMx3eZ2c7dPDpvP8Bpwiti
         qJ4057UDr8rSTNorILSernhAfa85VjFJnTqzPAd0RQ4drqD/j8mNW1YE0SIir/jOFdpZ
         h0zDXJDu5CodBjSeIZK+GhI5TSuRWwsS1c6jX/kwl3E5JfuuTKKq8I6xmZWlFTAagqYT
         9ibaNiXjCtDBnREMuaesivr3pDkb/jy3VDQX5NOeEihlzFJdqkPUNj496pN8lmQ3aI+a
         9DPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020874; x=1796625674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a94CZ35/XuSIHGREg7b/n8FjdjNlZ5kutCkPmV8JDl4=;
        b=ZYlkaL7Ag+hBir4ZhHcSyC3mHdDuny2FykXWbdfV/VJTcvzX9holxG6whp2iJ6Z0Rz
         bBXfnNFpXaqpA1DdTGU4E4X7Z6UWJ6/AXD7I51ONn+vmCrR9f/PlbLp6ZWG1QukF1QQj
         nm3liEhAvTpwZuwl5lI2yuKLyl16ZZUGMDP3kcTVKahOGzKuAGAXChw3pyUgGgwqQ31V
         8G63Br3+bNUoR2kxviTfzioTuZRVEL+tItUvk8agEYH/k5YUrVGt+UNELbWdMFgUiqdL
         23Baqve5dWIXsCAHgZcZhaw5fhD9l9YzuCcPETyIr8XItxPbhnjueiU2ZD4McWa2eOoU
         ApVw==
X-Forwarded-Encrypted: i=1; AL+hErH+xggKteaQeH6zVUsIa9pwT9THCdjACiX55PRND7P4/imfJ6tHG2OBIL3UNu3lMvSWWLgQ9aw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8W0vUmoIzy9SjeW5M1/E9wtKhexX75t/+zmeMyXOuVG044QN/g
	bvheDXMSMJQ87AM4Blti6cNIP8CAKCihoYyv3RrQm7h6pwZyOcxGJq3rO88NdGOGxYo=
X-Gm-Gg: AZFdTZc64bLtPCulBBe3JsxSP8qvy1dS8OiJIyemhJM7QDume5M3SeGBbWtU6mq2JUP
	rvZtxWMWSZdARawSAtOZI9py4kSXth5aPNO5HOmAeYegKQ7UzQo+hNjsT4g+Z36BnXsw9nLR5ph
	25FEsy0rkV62WeSkJuaRQJkGGcJQAl93aNPom1uCapko2+Jeh/lgoj7ackMLq5qezxZbzGgLyH/
	5yy6CBlaHfHKxeJk+4ro7eEiXwt/b3CKsws6LiJ9PdrxUfE7y6R5QX493WdWqNU8+GRYcoC/+Ck
	JaD8zzdm87chgVnkSSoVYpNlOsQcwiWlQ3zKt1SI6zLlCXVwMsDQxKqSTXv3e2qUa5hytm7oV4i
	9WjBSlaQgJMrfWTb0NYe0glg7Zc5OmrF2ZlMnlM11hxmrRjWn6gy+afwcdNROmqoBSo9pAGtHX5
	BzAXMdXy7paDOvL75Gy80peUowUl8UH6cI7iN5hhSS8lA3VrFXw0O4KNBRpMohTymBnu6CRUuHi
	8VoXU+74Qlw+x5u1SCk6MPC0hJvl4xAGjeRjSClihZTuT6d5wR1csPbSqDecousynv5K/H/MZN4
	R7rb4egg21dBPmoiqDzDsshh3MUzfMwaccxe9OjgcrEzXnRmAZybmfFvBgqtWZM9br/sGii1D4Q
	eXI/o75BN6QPcaKt/fpghpBEBDNM=
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr31075697eec.4.1796020873953;
        Sun, 29 Nov 2026 22:41:13 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm84193898eec.19.2026.11.29.22.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:41:13 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	willemb@google.com
Subject: Re: [PATCH net-next v4 11/12] selftests: net: add amt_v6.sh for an IPv6 outer transport
Date: Mon, 30 Nov 2026 06:41:09 +0000
Message-ID: <20261130064111.1858582-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179601051449.3146.7267005649784031183@kernel.org>
References: <20261129034652.1853485-12-omar@blockcast.net> <179601051449.3146.7267005649784031183@kernel.org>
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

On Mon, 30 Nov 2026 03:48:34 +0000, netdev-bot+sashiko@kernel.org wrote:
> What happens if tcpdump is still running but has not printed
> "listening on" after all 50 tries?

The loop ended and the sends went ahead, so the ff02::1 check could
pass with no capture behind it. v5 kills the capture and returns 2, the
harness-failure status, when "listening on" is still missing after the
loop, and test_mcast_discovery() accepts only 1 for the no-reply case.

> Is the "amtr is NOARP" part of this comment accurate?

No. ether_setup() runs last in amt_link_setup() and sets dev->flags to
IFF_BROADCAST | IFF_MULTICAST, so amtr goes through DAD. v5 drops the
parenthesis; $RELAY stays in the accept_dad loop.

> Can the inherited ERR trap fire inside this slowwait?

I checked on bash 5.2.21 with set -E and an ERR trap: three failing
`test -S` calls inside loopy_wait()'s `if out=$("$@")` did not run the
trap for the polled command, and nothing was printed. I have not tried
the bash versions CI uses. No change.

-- 
Omar
