Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675714;
	b=N9EGdITIFHXR5lVVoEuT8OEldRZ9uWolMNZuQQ0BNccdY2vV9kjlYMqz2BUU2iXTrdVq
	 qcl52wsI4WkPtupxuyb9vXoJ7nEFBokwzI5RlEJHPGX3EYImV6EGtmyOe7UMYfX4IdY+8
	 fswAmvITgpRbkSOTvScIHLC5bbpKZIImjkJ/V4E69hgjyWn1BL2KFWegdslmch70OFD8Q
	 gf6oeU/NCe4EPCPFuDk10FJDolUs3XJpNHZ3yVg30+I4j1jNSaX/JX9GKXZpHQkm7yw/T
	 NjdMValzhMe80q5fPtkfuytld7svZyxO2raGhrPAdBNYqHrERdK93sysPrmM3DtzFlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
	b=194Sw+jznVy34kpup23nwSJdOqgM905DZelZIIhdYRZl1h6NeuMixUCWa795wN3gTR9y
	 EyJKoFGaZ3UUnb+srhYiFI+eRYBpJHt4gDO5+JFz4fY1GJKfJLkyRnhOnN5VMJsw8U43C
	 lLO8Tp7lQe5ch3aF3SdruGDWEoyg004PqtWLKDJvpHG32bqUJ0h6YAt0mzpnP7RS+x5wy
	 pY+GERgdvFtYUcRDm9jV3N+ayEvdk+DEXCBa3QwGmb6u3cmFwEFBL4JE/vV0+ZuEXDFmm
	 HKDhodlm3yQxpH+MAC2ytaUkAipYsNvhlhT7bTUWT+SpQS52sKRUjaa2bd732++3nDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM4ZpoBV;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFC8606A696
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFC8606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM4ZpoBV
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso143145f8f.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675712; x=1797280512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
        b=wM4ZpoBVpNxK363GT2rsp1vMoIQTmqecfMfnaGcFgCLgifJJOP9RDc7zFjnIUHMi3q
         BYImDIcAnt2znLeMgQPbU3bwZLJhNxeot+g+kDet+W0+SRefT1BuDOsoFQmoEK6RES6w
         EWmHHnUaw5A8oT2TVwbIYsqvCUC7VAtexYmmQUOA6KaTPvZLnK8+r1HwA/OqbxDaN8FV
         iAitjR7svrJznCLjOorIbkHix1uAcEjCz6UepHQ8Z3vK9yN6dQ5EO+Gya5rRIORlfAs7
         k0xMBnUqZz/SEZCuNT1DE8elcku7bXzQwbGPLzaNSCnMbZr9I+dEjg7YkHR2YenRabzI
         nXwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675712; x=1797280512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
        b=TWswO6rXLzCfET3Z9rOmx8J0V5xtlEOqx340LGTVElRI3KteAgew6VE5rJjg+UapTH
         p7XvcHLSSSXxd5m+xl52cxp4AJyf7wRhXUBTmXgzJ91RudVhfJTi9/s+ZIFb7+sih1e/
         tKqxEpcqzObgIPvMVHbjUhhZh1zPzNZt2ybJ+Z8DSZe0xrDN6yx1V6T5lrGoQ5fTTr4r
         l33A8ll3YtnncdSW/s729duM/RKcMQnaS6zxn/+SM6hulVVVDWEY6mNMiptbuNLidEF/
         fR8McEM1kxE2VXVTXNu0hdjb7ex2QKDe59roYZw+n+By0LfShOkeb79Mpv1mAXxyJtsr
         j60g==
X-Gm-Message-State: APuU4Z+EeBHAkn6Sx7Yk0sJzsss0nhr1XMHiptHjoijehegBJFdQh1Iz
	kJFosEkWVnenfwDNDFR+m2We8s5htsLeWGdjvfIU+NHBBcU07tBCCX6689oCG1ni1Zz96g==
X-Gm-Gg: AZFdTZfOxtCig4MMrmQkVtqLklIazYlQhfVw9y72gS1r2Y6gG+X55nfW10beHRsg7qi
	uSmneMPeIv/FpBXGNSybltU6T6mRIlrZzp1+8mqo8QtzuTAlo1hPAckvcx7boOFME9jdCU4s9XP
	Jk4+awOixahLkRB3E7RsG8TqxR9rfv4w8dwr8+urcPJaG+J5nvQfu/aAPiuJ/PZioXIGC//DZVn
	AhozoUXWyzJGwrgQ0Zqcem/GAsVa8ZqBjIIjVrqya2s3nedsl0BtMyf9WaPwZG9vuk+GQyiMx2O
	T+kCjAxbLUClU0doRyZMJDQ3fkQY2gwUegyabyWefONX+P8Wjeb+PayQwDYakMsyFyGcll6Yq2g
	67RBYgsC+R94sPP+TFdtjT6+zQpuiGUFhlfHUWe8AajR+SSJHcKvzBTWp/fU0nSK1mHanBgl3ej
	tH98yxvE/ZijRM/1nqjE/Jlt8XQHN4pOZyQfi/RKoOJcT0QkVjosEeMvY6N1vXyqKF0xKMGuG+G
	f9/5V24kcQ+06sSaNBYEmfjRD2QWWFH5j1TFoNP7MpQ3mVWnKzwrBsbwI3PuimWMgHhh6yE80RD
	cueloEA1F+qzSa45jZLS8qvp/L9KTaO9k7VbMykh0arkRUk=
X-Received: by 2002:a05:600c:524d:b0:4bc:541:3765 with SMTP id 5b1f17b1804b1-4bc06bd562amr14866035e9.14.1796675712509;
        Mon, 07 Dec 2026 12:35:12 -0800 (PST)
Received: from nixos.tail416d29.ts.net ([46.56.66.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e63626sm1678625e9.3.2026.12.07.12.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:12 -0800 (PST)
From: Mathew Kastrama <mathewkastrama@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	Leonard Lausen <leonard@lausen.nl>,
	Mathew Kastrama <mathewkastrama@gmail.com>
Subject: [PATCH net 2/2] selftests: netfilter: cover IPv6 FIB throw routes
Date: Mon,  7 Dec 2026 22:34:38 +0200
Message-ID: <20261207203438.433842-3-mathewkastrama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207203438.433842-1-mathewkastrama@gmail.com>
References: <20261207203438.433842-1-mathewkastrama@gmail.com>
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

Extend the IPv6 policy rule checks in nft_fib.sh with a throw route for
the probe prefix in table 128. The rule lookup must skip it and resolve
the source through table 129, like "ip -6 route get" does.

Without the fix, the FIB expression stops at the throw route, the
counter for the expected output device stays at zero and the check
fails.

The test was drafted with an AI coding assistant (Claude, Anthropic).

Signed-off-by: Mathew Kastrama <mathewkastrama@gmail.com>
---
 tools/testing/selftests/net/netfilter/nft_fib.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_fib.sh b/tools/testing/selftests/net/netfilter/nft_fib.sh
index 25e13197f..a29596652 100755
--- a/tools/testing/selftests/net/netfilter/nft_fib.sh
+++ b/tools/testing/selftests/net/netfilter/nft_fib.sh
@@ -926,6 +926,11 @@ if ip -net "$nsrouter" -6 rule add pref 100 to dead:1::99 table 128 \
 		ip -net "$nsrouter" -6 route del table 128 default
 	fi
 
+	ip -net "$nsrouter" -6 route add throw dead:1::/64 \
+		table 128 || exit 1
+	test_fib_suppress "continue after throw route" veth0 || ret=1
+	ip -net "$nsrouter" -6 route del throw dead:1::/64 table 128
+
 	ip -net "$nsrouter" -6 rule del pref 100
 	ip -net "$nsrouter" -6 rule del pref 101
 	ip -net "$nsrouter" -6 route flush table 129
-- 
2.56.1

