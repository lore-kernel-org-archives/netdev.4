Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841410;
	b=s9yVaNJgYzsh2MU1L7A47KT1PVaL6O+JelqqB6l/bE+z0g3oUP2MyPFXpJa2o9iYCsrt
	 zqjlCcLb/cJZcxnIJA1PAaIlk3mfJMRfZUcVScS8zkpS9BcGLNRBaTU6EDR4ifWRU/7f5
	 y6ldnXJPEAVAZ6Y8NKZgHqJcwjG+8ILmTNsZhdnUn2/TSPWi2OEM+rMNoe0nXRcGI9Xy2
	 QNqRfG2sMG8lI/6hAY2In4CrQgZqd683LDAs624JV2QdyPDASYBJaVQpngiKfPWa8hS0+
	 HTXo6g/4W5PnfQW66PuxZDcbx9JLhLkx+oG3Pg3Y/D6JabOf0SmrlHHoBN4HuCLeO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1pjBsz8ZANK5/7z+l0bWzD6OnHsplqe1VdGmtxCLIZw=;
	b=CUkHlZiPFZ8t7HDibtvni7LUvqyxCOtnVTtuzSyPI+dkRK+9b+YByZighJj26F6lAhbf
	 9KRvWelZ53Wh8MrD4UCXh7Q06bFuxwBBDcsdNODw3Yr3lkN/R41HsSF8IBvG6yKPJAEG3
	 xhCasSHa2ftHFcTVKpUgrzefIRGE26zXZzEp+jRYnuNUNt9w/YKOIsjKMbT3olcWCtVHU
	 pdTxOHjd+9228cC7K+YydRXBiIb7UsyCDUemjOx2NE4mxSsX7YXDDKrGYujnDmYiFGI1I
	 CKuVfcdbojz6aZN8I2kNkS0TfmrnrqA0yaqZrVGxIUkhwSl3jOE0qqJKClmPj5jAbJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHrfoFrN;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AA9606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHrfoFrN
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so2353316c88.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841409; x=1797446209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pjBsz8ZANK5/7z+l0bWzD6OnHsplqe1VdGmtxCLIZw=;
        b=EHrfoFrN2PA39/dlUapdrA2y+KtFgvgzupeoZShJGICT1eBi5XM4ZvBaWqAr9eG18L
         NVirgERoEZPkNHpDUvhMmvbeG7AiesPBj5r+vB4wK6D1b1ZsEjtStb33s0tRBZkyO2wh
         PSg6/VL6VkmnKWzxXDi6AeOs6rET43/C/Ur2lubrXkS0uxAXAz2uhHxTdIgwU68M4IiR
         Pgeovq0l4BAns2Rf3xYFdbwblpLFJHtrVzj5kiw+Yc3sR42xzqA7y87ssiJx0nSPUC3e
         Gqj5z+TiAhPSI14ffzN6KrWU6vWWpf3ttSD5O67a8IAELiVZPBMlTyFngeiWQXbCm3Tp
         S8RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841409; x=1797446209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pjBsz8ZANK5/7z+l0bWzD6OnHsplqe1VdGmtxCLIZw=;
        b=LOeOtS4fM5OvA/XPmHrLiQPqDFY+Ju6FnGqxfqPoQgdyjfoPM1WZjbjET2VCwwOOQq
         39d0tTBUfPD6HvP3PikJ9hPsbnhMWZkVGJP9cNDjvJzhQz3bbW2IcxtyT77RM29XHXPX
         WTmnGh7gSSA99JMRJm2her0zSoBq5vx9FmT85/gyNCYCPs39bUovV4Qt+QTxxK2cIz0M
         qrmuzn26ZPJO5208qB5BvcyymB18tQvGMb6e6vnmCEQP05aEuxUZ7mRjbqqSESPHNs7h
         Hrz6uNcvVVhLGpm3Dc1DqQndg/qGwp8iJcdanrFatGJLgE2ZRz+cWKB6FYV2Lujc+3sH
         fVmw==
X-Gm-Message-State: APuU4Z83RpektfzK0zGgKtiJyYIXoeZe1PTRKWst+HgbkwG3p15AcX0V
	m/PSjVVB3nIgt+UpaINsMZGCqWuU9rY+YnrH2aT/q4IV7AOyODGYR8ISVc9OcYQvwyESkQ==
X-Gm-Gg: AZFdTZcEkkS4ii3kBP+QOajw9MZ/MnbAMo/OJl+t1PclDnLcCgUm2y0S91DXVZVRtLQ
	fpztHOfSEL/Z1dFpc6e8fIUS39B3O3c/DK3D/SRODk589EFC0NYT4FGw/hJSCFOpPB4XblMF2MW
	BaFHq8Old2F9UVebqBPc0ErZnksotTsEJTb9mlci5n3++e+UuTGQJCZogCPhjJhwJXOIG6gt0wn
	NDKTbgnW9bRwjMGaS4z9l4zL2rRqbyXOVp2ClTXPH8ZNujgEUWVni1Nu3tmXhVjeHZfilXuxdlQ
	n83LVLT6H7tB3UbEfO3i0KCQNSxfsNGbmNIj4WVu9eBaAhVSEfmJnaMC4i31ujxz+Nw8tsJaMsa
	80E48BUQXlxay3Y8Sq1aUzoBqYrpIZ4yLan0ZQ2/3oriCUBztWwZVaTumgGVz/0rBpmKY1/ejbO
	FD9LEzPLvtaqmVZ3Sti5t2M/4h/z7ybm0TZsdHyIFR0YLRadeG4FMvLlH8XEjiQTd5UTL6jojky
	+lI7YOOlPKPNHUT6Ay9edH32hf3JbrY2milx81vkoZDg4ooMsRn350LOdU81TtUZtGYFKX+puk5
	2g9RD0n+R84V0CwH62ByUOB1vGuOl/q0/x0OU9GiG3gZxYVXz5vLpSFOxo4E8DJjTt1FbFMkvlt
	Zxj/D1cU1nQ==
X-Received: by 2002:a05:701a:ccc9:10b0:1b5:c1c7:6a41 with SMTP id a92af1059eb24-1b5fe85d29bmr2816944c88.23.1796841408793;
        Wed, 09 Dec 2026 10:36:48 -0800 (PST)
Received: from mariano-dell.taild6b28d.ts.net ([190.246.206.79])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm12624064c88.10.2026.12.09.10.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:36:48 -0800 (PST)
Sender: Mariano Baragiola <mariano.ignacio.baragiola@gmail.com>
From: Mariano Baragiola <mbaragiola@linux.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org
Subject: [PATCH net v2] selftests: net: hsr: reject duplicate ping replies
Date: Wed,  9 Dec 2026 15:36:44 -0300
Message-ID: <20261209183644.2085488-1-mbaragiola@linux.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <CAEEjyQDMPn9F5sWsGYWPaOkE42vZ7VhVVfUjquRRC4J9XZEE0Q@mail.gmail.com>
References: <CAEEjyQDMPn9F5sWsGYWPaOkE42vZ7VhVVfUjquRRC4J9XZEE0Q@mail.gmail.com>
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

The output normalizer in do_ping_long() discards ping's duplicate
counter. A summary with ten replies, one or more duplicates, and no
loss can therefore pass even though the test says that it rejects
duplicates.

Gemini 4 Neon in Antigravity CLI found the bug during code review.
Confirm it with a live veth pair and netem, without changing the kernel:

  ip netns add a; ip netns add b
  trap 'ip netns del a; ip netns del b' EXIT
  ip link add va netns a type veth peer name vb netns b
  ip -n a addr add 192.0.2.1/24 dev va
  ip -n b addr add 192.0.2.2/24 dev vb
  ip -n a link set va up; ip -n b link set vb up
  ip netns exec b tc qdisc add dev vb root netem duplicate 100%
  cd tools/testing/selftests/net/hsr; source ./hsr_common.sh
  do_ping_long a 192.0.2.2

iputils reported 10 received replies and 9 duplicates. The unpatched
helper returned success. Reject a positive duplicate counter separately
for both iputils and BusyBox formats. Keep the existing normalizer for
other ping summary differences, and include one more field so an
explicit zero duplicate count remains valid.

The same live reproducer failed as expected after the change. A clean
veth run passed. Live BusyBox duplicate and clean cases behaved as
expected. Eighteen format fixtures passed. hsr_ping.sh, prp_ping.sh, and
hsr_redbox.sh passed against the host kernel; hsr_prp_redbox.sh skipped
because that kernel lacks PRP RedBox interlink support.

Fixes: 40b90bf60ce1 ("test: hsr: Extract version agnostic information from ping command output")
Signed-off-by: Mariano Baragiola <mbaragiola@linux.com>
---
Changes in v2:
- Rebase onto the current net tree.
- Resend without transport line wrapping; no code changes.

 tools/testing/selftests/net/hsr/hsr_common.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh b/tools/testing/selftests/net/hsr/hsr_common.sh
index 1dc882ac1c7..9c94597b0ac 100644
--- a/tools/testing/selftests/net/hsr/hsr_common.sh
+++ b/tools/testing/selftests/net/hsr/hsr_common.sh
@@ -50,9 +50,10 @@ do_ping_long()
 		return 1
 	fi
 
-	VAL="$(echo $OUT | cut -d' ' -f1-8)"
+	VAL="$(echo $OUT | cut -d' ' -f1-9)"
 	SED_VAL="$(echo ${VAL} | sed -r -e 's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2 received \3 loss/')"
-	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
+	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
+	   [[ "${OUT}" =~ [[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?, ]]
 	then
 		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
 		echo "Expect to send and receive 10 packets and no duplicates."
-- 
2.52.1

