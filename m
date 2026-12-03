Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341703;
	b=rKNWQCShdQtvGsksrP5cnChL4FqaVG4vNiZKfGF20voTmOSMryJimjSrxcDpneq9GgDU
	 iop+oLa2B7lfKh0SOgKZPrIUyPYVSgV0g7ij5D5wa6/FyEgUXPzvYzU0QhRQcFBF6rOJQ
	 +4XuA7q53UcYKbks4XRG1iKZ6WsGhByGYstiXMegX8gf+a6SFiCY6tVsrVjzWU3CiOdpe
	 P62gtNpAtABagzRhAlngh7zuOZEogmOIpPlcMNLGS5oQXTfyCQuDOADegvBzGpz03zRWa
	 wjlHmCosqaKUFAuPeZGQcY/O8fWkfLPRIAwHVh0MOiHNQC6yy+ss8cXwFz0uu6cpK/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cB5xF+RP5VnO62e5D0Ow7WQnCv0SOHy/NGOvOZt1sdo=;
	b=UpKZEwWUTMnk4U6hn2kzZvdOgyGPaAKKGgodEXPdstJQKqVtPifmI9xn2S+BZqWDcZAm
	 md9RKJE3MQHXzVXX9a7zvr6MHDx8/uf1gKO3GnxHySUFnkL5PRplKayRUZ6s2mZSaP/eP
	 En1vT6omcJuHjwx8tFDkPyA+ezL2bI2lM3+uLbhL9iwkFD1FxhXQQBNlesAHcTi7i718Q
	 fB18Obs7NhzFcclB0mSryv1yI0wvhy+m4262Xe5ztSIpzajr9UvvruiaJzfaQfit/MOps
	 Tqo9wnNLKxBN6f0qcoGM3wEOsh6JxkG78X402evU+sazLwN4g2YQD8et3k1KWTs7PAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uUOun9Bj;
	arc=none smtp.remote-ip=209.85.128.98
Received: from mail-wm1-f98.google.com (mail-wm1-f98.google.com [209.85.128.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F52A606A332
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 23:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F52A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uUOun9Bj
Received: by mail-wm1-f98.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so2590375e9.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 15:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796341702; x=1796946502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cB5xF+RP5VnO62e5D0Ow7WQnCv0SOHy/NGOvOZt1sdo=;
        b=uUOun9Bj4G9/bD7YkVsKP2fixJA3j8QK+JB+Bw41sKnDwzKsJT1Qht9v9gaKgisccp
         adCDIIHdLEhO87Pg+oRLoymQq2g6JFjwtj1Qk4Am5z6lwjTqkUil9M4nlCNQhKA5GL3/
         VA+6H1+E6sSTYj8OxIhWQ1VOpvbxOTZgPMfkgmvYIE3dgvDbs+MHZkUWU/1Kh9sExoJB
         mwwQz6b2FamtrANIBcrnz9ZAyEONqN8VfZdC+g+waeJl5Sa9wx7U3LUzdRk2jg7VagFe
         NUHsodJ01Q4jD7xfKq0J9HfDUjfX02PUx674CwExIqYa7Mm+gCqy+IB8W9N3S9GVagI/
         HXrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341702; x=1796946502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cB5xF+RP5VnO62e5D0Ow7WQnCv0SOHy/NGOvOZt1sdo=;
        b=zCl7NC9GKYGma+vjAF6JhmAdUts7Sv4sQ7RpMU+BbxFsx13+osyrhfodnKOxid3CaE
         58/pd8ZGGAaXNeTcsPFS2BOaHVjZ30eF8NrCTCskC3FUwhuECyTgr+SFf4S9nNIYH+LB
         nVchxbfW17776Fc21RFZU8fnO2VXBK5fTp1wBi7H4sGlrk6aNhrzSSDR8Ud03+5dt/VV
         opPaeFxdXbwIwlO7Q7pavXV1pYnu/Bs6NU4TE9PY/GH7MFZ8WtXXGrdtsYwAoZ8GV6jS
         4gOXy5w1KGTw6rTCUBvPe7+qRvdZHE9rTYYxb/uy4wJJDnl0FF2HjoLpQ9XKv0gCjiHo
         LXxA==
X-Forwarded-Encrypted: i=1; AL+hErFiTFvrXOYwXht8ea7YkUUqWKNDvZ9VBFfArODg2cL+JgTekNfjKPtqoWz4QtKzaW7oUKSu+ow=@vger.kernel.org
X-Gm-Message-State: APuU4Z9g3+8MshnXRfThFly5yKSX7CRWRq5idBBbOXuOg0MgBlVLLhd4
	NyLOWRJ7h1uDC9rJIvoHkeq6f3LiT7F7LIzA94wb1RZxkSiz0TfQRyTkt/QR/cjydP1pVxXAjE5
	ZuuzXJCIKGZ1M/u7n+tZW1oOJsIFFJW5bnPWH
X-Gm-Gg: AZFdTZd2c5TzbuuC5FJEybPaEo+6wMAWFIxNq4dSKr5IRCDhGB00sYwJ+b1vy5TDVsL
	RpOKCUAphsJNWCs/a26w3c310C1Y7dg0fIcOGqmuHH8pmjClcGmUueAIbxqejIQPm7GPr0vT4tg
	7yCGR7fjiEor6NMpsZgKqDPn02beqSpXJIJQgujmJ7MPoQUeIbIozJG+JRVJGTVXPPKbcfZnMD7
	4a9GlYMODjBC5/npkJF5s0MJgOgk063pocCV2ZiPw3cGDg1dK6yiaKdqtzGETSA4Mw3Nau3FgEl
	Cxa/pryrxYQFBQgOKar8ae4IrlzE6IgFU5L2n9XgUkxq23wurnGbDA91O+6GHbsu/Fmm02keUtF
	ml8HUsJnpjiY1Iix1JAhyBKdSKU+x4Cx00JKCbgs=
X-Received: by 2002:a05:600c:8b71:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bbeb8f95a9mr3526545e9.32.1796341701774;
        Thu, 03 Dec 2026 15:48:21 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5b1f17b1804b1-4bbea12e657sm1661775e9.11.2026.12.03.15.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:48:21 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 5C28334103F;
	Thu,  3 Dec 2026 15:48:20 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tim Menninger <tmenninger@everpuredata.com>
Subject: [PATCH v2 2/3] selftests: fib_nexthops: Check the IPv6 multipath source address
Date: Thu,  3 Dec 2026 23:47:19 +0000
Message-ID: <20261203234720.2428689-3-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203234720.2428689-1-tmenninger@everpuredata.com>
References: <20261203234720.2428689-1-tmenninger@everpuredata.com>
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

Extend ipv6_mpath_select to check that, for a destination hashed to each
member of a multipath nexthop group, the reported source address belongs
to the device of the selected nexthop. Without "ipv6: Use the selected
nexthop for source address selection", the source address always comes
from the first nexthop's device and the check fails for the other
member.

Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
Changes in v2:
- New patch

 tools/testing/selftests/net/fib_nexthops.sh | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
index adbec51917eb..cdc8d53d87ac 100755
--- a/tools/testing/selftests/net/fib_nexthops.sh
+++ b/tools/testing/selftests/net/fib_nexthops.sh
@@ -387,6 +387,16 @@ get_route_dev()
 	fi
 }
 
+get_route_prefsrc()
+{
+	local pfx="$1"
+	local out
+
+	if out=$($IP -j route get "$pfx" | jq -re ".[0].prefsrc"); then
+		echo "$out"
+	fi
+}
+
 check_route_dev()
 {
 	local pfx="$1"
@@ -867,6 +877,31 @@ ipv6_mpath_select()
 	done
 	log_test $rc 0 "Use valid neighbor during multipath selection"
 
+	# The source address must belong to the selected nexthop's device,
+	# not the device of the group's first nexthop.
+	local -A srcs
+	srcs=([veth1]=2001:db8:91::1 [veth3]=2001:db8:92::1)
+	rc=0
+	for dev in veth1 veth3; do
+		match=0
+		for h in {1..65535}; do
+			addr=$(printf "2001:db8:101::%x" $h)
+			if [ "$(get_route_dev "$addr")" = "$dev" ]; then
+				match=1
+				break
+			fi
+		done
+		if (( match == 0 )); then
+			echo "SKIP: Did not find a route using device $dev"
+			return $ksft_skip
+		fi
+		if ! check_output "$(get_route_prefsrc "$addr")" "${srcs[$dev]}"; then
+			rc=1
+			break
+		fi
+	done
+	log_test $rc 0 "Source address of selected multipath nexthop"
+
 	run_cmd "$IP neigh add 2001:db8:91::2 dev veth1 nud incomplete"
 	run_cmd "$IP neigh add 2001:db8:92::2 dev veth3 nud incomplete"
 	run_cmd "$IP route get 2001:db8:101::1"
-- 
2.53.0

