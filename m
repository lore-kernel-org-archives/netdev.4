Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897833;
	b=gmt+ATdaTUT7yLAhU7uaiOkDL+C79/m7n5PM7KAxBvIKjK3s7aTkANm1yzynKZJN4oAT
	 Gza7kGk/CsOGAnEt48s9/smI6MB17JEYEbKkcd4zIvnc6hZ1xTZk8TVKupI35L3olQ0Zb
	 /tw0Q+PM14aN896V99hQbbxJqUM35NFyJObUglzcvffHb2P2aPZN6Lw6g+LPdl5T9NsiQ
	 4+Y/Gti7paSkzyDcCEUqROIHCMsubMAcEr6wykb4hZePSKobdi8/Qlodp9ZOOXseXXJ93
	 nGMLqr7jgrlmoljNdpnqCUrF8HxhGlMOO1tTi6f8PWTJDNcyZLYvTk367W3S2H1q0Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ugrLHlpOCI/EpkMnRojhlRbFVxK3m3kj3y0RD4OMh4U=;
	b=X2wle9xuIaGx1bUU/Vtw5YOqCXxGsTc0spJwter2sWAoEGDViYKOhnH6+n4l2giuDFJn
	 twyYLmVNtKY014Wzl02m00ejJk4jMfc3mnFrOE85yCsGEtYSSdak6yfw1kD981yW8ttrd
	 jfXap9DNfjkMTuR63BGI0mbVpVmrntePZETA0FzHOSJ78jBL9wxm822IslMRc8yXaRKLA
	 v/jXuC4vMaJwe8elf2Vtm/pHYuFEH8+CvXGKVjAVGv47bVTzi1SSuxsR0Ug9urUO3hNM6
	 J3niz8L1fiB78hPFb5fRTFy0v/mTItNG62yScMwfbRd8/1vhutMT8z1msa1ov0wz+8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjLEWoRI;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08C0606A684
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08C0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjLEWoRI
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso610127eec.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897832; x=1797502632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ugrLHlpOCI/EpkMnRojhlRbFVxK3m3kj3y0RD4OMh4U=;
        b=fjLEWoRIfyoNXQVNmm0HMosylmgDZZ/tV3agSmJ+uGt2XlZMH1/J7SzPfN9j01s679
         8TDSRBHMJujCWRSufyUNhsC4PTtM92cw98zXJkcpJWBN+tLOMilPk/Ow8abpvOB+92e3
         HiyisI/2mbNBw3dL6wTu0lbhrN4Bwg0YoGeGaA3CMvljusYdCjgtg+4h4KmHwKyx29dU
         cZ20uAZIv7M/DCW73fx3XA8p3+az/CNkBfENebNWvrdsirk5yCB/fXUpVT1SUwY5FF6a
         oft56DxyQ1HA6N9IrJINOuMz/c4v6t8A4FRh00NxY0p+TszaU4RZ8ZFXfhBIhydwxel7
         xTAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897832; x=1797502632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ugrLHlpOCI/EpkMnRojhlRbFVxK3m3kj3y0RD4OMh4U=;
        b=nRYVGfpP3Rr5YnHhJ4Mdit0winjPo0IhnYZKycbK19UAn6SHCpfPPbt+SkWzI9pR1q
         51mB2qbyauqJ94WYnv9RI33zG64eg0SirLtTEmKFf+tVLhH0+VBbPCS880mf+z5XZhHD
         8bxEqgDr0R1kB3E40CNJI65RRQYIOGbY7JHGtjT7X+tR78wokmuSXwv4ifdWYNy5HWAJ
         lHY2dUVTjs6kCdP/2Pd0rBS7mMlQfLHeFWmkmXku+DHUI+o3lzrikvgXxpnTXtv1EwQz
         A6x0Zv1BmjaUk252L+CuzZLXxJqat2yq9LzaeMVGXQI38XJc0FXzrhZdwbFbDkxe1Knb
         k2bA==
X-Gm-Message-State: AB4q+uHk0n+TX56X18uMJr/WhxwkNaXjhtDAbkWYU5PiR8CeEeOREbCi
	PN1B75DVXeiNprZ4QjVxOKZg0qINBl2KIigR00M6+0rlX2XnyDc/peN0Tn8CsdH0q1JXDw==
X-Gm-Gg: AZFdTZf/qP0h2ySSWQNVzisrOxZsVD/PEz5cs1GVm1/xgjnqXZTZDbD6jMpKPfhgMyN
	6IJmF61ym+vULWFI1Lb4zG7ItQkJGGj4mZS6i5nklZCM1Ad+jrF2af4kST78c4eWB0zf6eGP6mT
	nN5bDRPgtTMSw+r5NfmoGvb9aquN1Dq/4jGEVK8Q7/OiIJjj1WnGhJv6BzmZaX+OX0plcUY6VTn
	SJvYxarsj83Rfim0Szm8ljZD+iwqB+s+qS6V+lDuEMqbBBtxU/DxSCZYVGXx4kzH4+yRROskLSN
	XBcLpVKoQAi0u6g4VMZTgefRBZYcv/VSi+AIBV8xS5hjiJcRYAqthpmHUd5poyBIjwv4febtMBJ
	YGjMFxSCEh7+Zq6QZZgsGJEN/4VVdnbUtPxluRMFSOXtN0ttsOHRww7t+d44YpVw0HLME69OZkp
	wUHlUDeqogP04W/5jpOq7Ade+TLUZe3zJyZjfHAfa77FViB0PqddSJtWFgODRdsC7vqDu/pMKMi
	uGf0LULgypQN0tcP1r412yzecaEiFVld/8dJ7wy8JBKEDuwhX9sRaZgVV26FtTAcQJpFhp88uIG
	us6c+FxC+houj2Yn2SFY3WPkC1zr9udnjRtkBmG5o+MHbwh7Q6b8QK3kXve+SBPMphpYjAu6NHX
	TvqkZ6jlvTg==
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-389bc40a3bamr5878216eec.41.1796897831734;
        Thu, 10 Dec 2026 02:17:11 -0800 (PST)
Received: from mariano-dell.taild6b28d.ts.net ([190.246.206.79])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm19113280eec.12.2026.12.10.02.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:17:11 -0800 (PST)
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
	shuah@kernel.org,
	hangbin.liu@linux.dev
Subject: [PATCH net-next v3] selftests: net: hsr: reject duplicate ping replies
Date: Thu, 10 Dec 2026 07:17:06 -0300
Message-ID: <20261210101706.2637760-1-mbaragiola@linux.com>
X-Mailer: git-send-email 2.52.1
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

Gemini 4 Neon in Antigravity CLI found the issue during code review. It
was not observed during a normal HSR test run. Reproduce it by using
netem to duplicate replies on a live veth pair, without changing the
kernel:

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

Signed-off-by: Mariano Baragiola <mbaragiola@linux.com>
---
Changes in v3:
- Target net-next and drop the Fixes tag because the issue was found in
  review and was not observed during a normal HSR test run.
- State that the live reproducer deliberately injects duplicate packets.
- Move the duplicate pattern to a local variable to keep lines short.
- Start a new thread as requested.

 tools/testing/selftests/net/hsr/hsr_common.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh b/tools/testing/selftests/net/hsr/hsr_common.sh
index 1dc882ac1c7..dcffc40b43d 100644
--- a/tools/testing/selftests/net/hsr/hsr_common.sh
+++ b/tools/testing/selftests/net/hsr/hsr_common.sh
@@ -37,6 +37,7 @@ do_ping_long()
 	local netns="$1"
 	local connect_addr="$2"
 	local ping_args="-q -c 10 -i 0.1"
+	local dup_re='[[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?,'
 
 	if is_v6 "${connect_addr}"; then
 		$ipv6 || return 0
@@ -50,9 +51,10 @@ do_ping_long()
 		return 1
 	fi
 
-	VAL="$(echo $OUT | cut -d' ' -f1-8)"
+	VAL="$(echo $OUT | cut -d' ' -f1-9)"
 	SED_VAL="$(echo ${VAL} | sed -r -e 's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2 received \3 loss/')"
-	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
+	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
+	   [[ "${OUT}" =~ ${dup_re} ]]
 	then
 		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
 		echo "Expect to send and receive 10 packets and no duplicates."
-- 
2.52.1

