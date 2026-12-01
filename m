Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109155;
	b=uEi/HalCTcdxdM5DBWK1KteGpVD2rYsAnxTojyHiBq9E+O7z3a+54rNIHFlRZmvJs2pz
	 5ES9wXyG2Zu4NB6DJti7YshU6mKZuzgdLQmGomaSAdlgMI1d3EU18MmVVgwAb6SteWKUY
	 prgjfkVMvyc58Ib1gNFkWuEwXa54c8C4olAlvQ6fK/a64LIDQHSIZvvMCVZG4vBxHcDOj
	 KCidD39Qt5jmvYS74k80rJZkSrihwBNpw6DKaRLRwmLzZ22Hq6avT27XhuC25lh/6I2t9
	 F0OVhfLvid3/L11lfoWR+qYK/CWXmrc7zlgK9Z0hgSqoYDMTmy9T5LYUEZX28RiukTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
	b=185U64ZxYtNBrnIawx4a99cuHFul+JMSt6h88yCnVgyUJRn18BRH6qobvXsCGH2/d+57
	 HJ1DYSZH3hERwad4yY2B5MNXibRj9iI0QHnphI7tIGPSf3tVoY8OrDpwPqFc/Aqed/Ftf
	 OPzLSlQzidBM0RsLQBhDo9am8y34oWErQ8c7NM6exZynJhfD73K5HVdK5Zzw+5kEiPnRf
	 Bg0Jh1/yTZ/bC8Bh9jAqwEszMB4hq69Ig5oYpOLTz5oRy5MvsuwEZcH4IuzmY0kWfK9lm
	 bwOEle0RJioAba5lKgoPAliNx8BcKEMZlmUqWnUxT4xbM+Fr6e3buvJx3dgMm/5M1ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVDxuzOi;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1CB606A33E
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1CB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVDxuzOi
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c506187deb9so186867966b.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109147; x=1796713947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
        b=aVDxuzOirOl7Ke3QEqoFrdkd/IBIOPmXygCr1TmZhiFa7QB8inlZb+ZjCwVHgTPmmt
         p4oqG0ytIj3sWhoQVcX+EFoYeYg1FrarbpcG++Tu/RQgTRjWQ0uP2FZ24DGXgc/tOznL
         sRDGOy+4Qkr1cygeokDG5kY6i8BDrLCnrI3iBiy32gjzVskuXRmutQQZ21ivvRmmTaJL
         OJut58OsuNp2/78XH1APl30FMgXp3gQMBDYazImUej7R/taWeA3UaKVD/cRpvZplfcIs
         9lKAf0jiIqxEZwZShWlSZu3VnjvfpVuA1kJDprrMhJAJ+WkI0HIk+hUF7Bs+eWPYOCKx
         4G0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109147; x=1796713947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
        b=TbpmSrgk6a4qgNiS7GI4VkXS6lzQN9i/PF/hL4p0nhMNFaqJ3AMIgIE4qk2gAGJozn
         M3aDe3xQf9IMxtFBtg9LYdKE0r1l6BLcNHyAye7r3zDtMcXBTIPc9vmmsB9Fw9zGPsfC
         /4qHYKMoocYBRd9I2znme5m+NBVibiIbm2nQkAsYMzuiw9BPLIwydo744nGaHrXXaYt/
         gWHGIpS1GqeCgAHH7OlHh2lkMRKGSF5nzlz8ocEPufOyV/+cJc3QPrkiQvr+DaOgAlVh
         NtMr+Pp+YAGbm40LQJ2KarSNNmLv94Fejtz742tRGTLGMvixNzn1R4W4o+swCLNsKyjG
         I4PQ==
X-Forwarded-Encrypted: i=1; AL+hErGzqa+t+BT3ciVTHu+/d+cEDg/hrqKYZk/qFlsB7YcMVYbJE5mxYWYxjVy1Hy9JLiFrU0P7S6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IBr0uONGC0BeTTeaqbpDeLf6sj9ZUjzyTZis0u6bQoG+A/dga
	j+UOA9O+FbvrIYD/ppBFZaHHeo2a5wozx4Q7SHD9cXbcmskc4925h/Dl
X-Gm-Gg: AZFdTZfhvOdiREWzqllQ9JgyC1zPcnq3I4wAux5sUGK+5zDZY7Qgo6KLQ5xfJcu/ag3
	+bUBbBSZGh4zL3DdZ5A06NguYRKPx8Os2tP3a/yMWxAUz8C8jg3KVPzMFBhN1VFYc1ckG48Pijz
	8rLldvjfrMJhbcIyyKeBM54PlVByTjnoNmywOHeFbKPcNcEl4N1g+8tbUcCpKZtX0vDWudJgXsq
	Sf6YVlG5A4z57vmwniEfYYsjkMvhnxFjvXswzryztRSqlYvpRc2AFpy82Ps1s/og8CUerToDhwQ
	UUnrteBKjp2a8kZ3ZpS8PwRR/RA5USz79nyXb8ibsmF9l5p0l73j9bFpfofXvZDeH/ooR9zOxA4
	Wa+VhwDF4pWiieNvWsUHYr7KxLKrjY0CaEgPtCrwd4/XCUwWavy91SKoCMilp5PNxw1eT9E59Dn
	BwAs3a5U9WnIpWV1fYZOt5b+YQ0gHfy+0a3uGdbcDePQBTXzoO1BLHlGvtgAmHhifqK11tQPLQ4
	Xmly8RTlnnd6dmPUBMHM+1QZcYAChN/NJbGl1WpqZNFp8ht+Mz7rOuEWKmln5ttdNOQMTdsc4r1
	EzDMIqvm7s56MW1z0QPSvn77ZIWbzkUp+jUiWKCug5NIuXDzqBzON7DhUZ6fo/afN+G4RmDh
X-Received: by 2002:a17:906:26c5:b0:c51:3b84:6fb8 with SMTP id a640c23a62f3a-c513b84886cmr2562803966b.4.1796109146531;
        Mon, 30 Nov 2026 23:12:26 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm593366066b.14.2026.11.30.23.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:12:25 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: tianyi@cloudflare.com,
	hangbin.liu@linux.dev
Cc: willemb@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v8 1/2] selftests: net: veth: derive invalid-tx test value from kernel max
Date: Tue,  1 Dec 2026 08:12:05 +0100
Message-ID: <20261201071206.7311-2-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201071206.7311-1-emmaonana18@gmail.com>
References: <20261201071206.7311-1-emmaonana18@gmail.com>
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

The "setting invalid channels nr" check treats CPUS+1 (CPUS=`nproc`)
as an invalid tx count, but the kernel allows up to max_tx, for veth
that is num_possible_cpus(). On hosts where nproc < num_possible_cpus
(taskset/cpuset confinement, QEMU maxcpus slots, hotplug firmware),
the ethtool -L call succeeds and chk_channels() reports a false
failure. With failure propagation fixed, this fails the whole script.

Query the kernel-reported maximum with ethtool -l (the same parsing
idiom chk_channels() uses, first match) and attempt max+1, which is
invalid on every host.

Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
 tools/testing/selftests/net/veth.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index 9496b599d722c..bd0d19c49b7cd 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -569,7 +569,9 @@ fi
 ip netns exec $NS_DST ethtool -L veth$DST combined 2 2>/dev/null
 chk_channels "bad setting: combined channels" $DST $CUR_RX $CUR_TX
 
-ip netns exec $NS_DST ethtool -L veth$DST tx $((CPUS + 1)) 2>/dev/null
+MAX_TX=`ip netns exec $NS_DST ethtool -l veth$DST |\
+	grep TX: | head -n 1 | awk '{print $2}'`
+ip netns exec $NS_DST ethtool -L veth$DST tx $((MAX_TX + 1)) 2>/dev/null
 chk_channels "setting invalid channels nr" $DST $CUR_RX $CUR_TX
 
 if [ $CPUS -gt 1 ]; then
-- 
2.43.0

