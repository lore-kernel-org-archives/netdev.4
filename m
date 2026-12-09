Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805210;
	b=0JCjzcrvzdKk3Xr42p2Qsof30AyFNql5eGDNTVJd3ePoxN78/XTB/ihR9ge+F7XpUGDg
	 duE1gbb295XT9p4H7lFMG4JEMfJP4cskIXHkCSasjISy1EWrp/TzZA7tlLER7IvaowHvf
	 EGQ4zwaTYXTn0p0ZYq8A75NoilVo+CuQHGsjs3v8pkY6omSuin3aZnTzNoKU27ekWbpP2
	 v/GkImfFFv+TQawvJjRoDqDBGmYoDiUqYKpZ2w4T4a/z5fum8lev/o5RY1rGfWm/Ik+y4
	 2r5xbjFtocIYJwnlF7grbSckTQb3P7Njtw6VVKz+tZ33AEUw28lQX3YUppehKmDjaYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805210;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=F7lsmfhlJSNFZXdwAeGYQls05BvLl5ohgbAbPO6M5eY=;
	b=VGAA+bL8P/Pu4ZiDLW8blM44lQeRetEj0oIUYIGOq9w8qCn38KkaaSEh/EptoYN3hiSS
	 s3FXqRJSaAGDtZvI0K8W+yREVUN9UxvQVAbafqslB+zem6jtfYMTqv+yl4wPKfJGO0lKX
	 zi0U1THpb4DCI6bSdpWhHW29RxAlV81hx9tYJOjcVRVGxs49DmMgwA3MeFcSEdjxSOn4Z
	 WlhP8MpdbHz0LkyFi7Twp2CJagz9ezMWCuVUua+mkb8QgoNE7v839XQjy7Momjx62EPU5
	 zpw+py8UMvsp7L9dQY8FLimq5rD7QfIrmiBWJX21CcL/pvjETaornyIdv3odAx9CfSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4B6606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B4B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso165217241.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:33:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805209; cv=none;
        d=google.com; s=arc-20260327;
        b=BvVoqBoQIuudpS5al8tMKHrH+AI11/T3a+yB3J3HOL19yCiMRz3ZwJhsqgrTTAkvAj
         RvTntRQ2ZUNz4zipEn5VSaHmbZje02xZqF5SZW96pPaTEhsgt+eNdXpbKy3LkjinZGwo
         MaSxNY99Z0hFOsNU39GjwiQozoKD46gbIgFLgotF5O6HPGxweLi/rnNlONwhCmumKHzj
         vdZjVrFXzYO/M1OUh29588iYI6bWB5CF0fhvTfb1HT3+98daSjifUS+gVdR20z63XczU
         AUXkQn20UJdUhTu57oSw7tiNYB1x+lNEldZ0qUnybmzqBqFHGzrOXyR7YGSEzhuXvAmv
         c1qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from;
        bh=F7lsmfhlJSNFZXdwAeGYQls05BvLl5ohgbAbPO6M5eY=;
        fh=Mbb1gb4hXSs3G3KKtNIrPn0bpobG8junzCr00CH3E98=;
        b=poaXjvsch5yGGVdUQ5FM2pVO2gPKafQpfGG1LAuupY7zSBkjHX117F/V5VwCBkXrUK
         T8PBHSXWhYznBCP8p6//e+8HrC7b/RD+RxxCZLMYs4PZQzNypTk78tf24rJwXtAR0nfA
         9Fy/p9gGVdsws5/oGgZtd2/PYit43kbZr/doCJNc7lSvFrE9hHvbw7AKTpJkLbfOqbFV
         KvIiLyFw1ldoUwD5zxXuSWBjG/XO2PfSXlPHtM6x2C5B7msV59bFdsLQTTe1+RpAA2mr
         mL053GhZrqQzXFOpbE3sfkxfTd+XZxNrTjx5/wbhsdzacThcZN32Y/gcifVeXyxgnLY1
         63Rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805209; x=1797410009;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F7lsmfhlJSNFZXdwAeGYQls05BvLl5ohgbAbPO6M5eY=;
        b=b9k4vg7ddAvXMu5oIx9klnPlYplski708zBWsXmmFwnhMYmEEh8ozminJb72HsUo3O
         JeHqeTzUv1F/3brHktQnzSPvIOmvgVIOuUgqqk+i1JjP3kUyzsvZpjkGAFM/6bxkX2fD
         kc//1acYcTqHYLkipY1vp+Sodbqwy5nt+w79lGRDNygIceWcOaJN3G3n7zr1XhQmgrkF
         m/jiFS2nVb8IDzhinGr7LaVrUWQdN99A9OHDHMmUR8HA4F+8VrqZ5uXOFxmNjAo9l0zn
         G/Fz7+2vnHDFWmdjLYK8f6RIVs9Z+MTrUnZidEchSctzMWx9BKPGOnFo8dgvBwSrPz/z
         4H2A==
X-Gm-Message-State: AB4q+uHLiAFqTtrP7pOWwdah+PjHIppiSzEV4TfBtKmczUpLJ1Pe7had
	WGUSjjjUSOPYD6OP0g8pLMqCZhYx+O9nmQXfTJRhVnszTZiviJDkCZHildwnUfm7UgeDHn4w0Je
	GBUwJgXoWjVSyy/DVVlc0CTyfPo+R2jwJN9M0
X-Gm-Gg: AZFdTZdsDNw40CxBTDEeHmQfzeZp9tfTy0RqVC5Dg+ta681ypJkPazENfbpPk8EP8FI
	biBdGXZkUh3HbQKTsMzKPh1tV9bn+BnaqdNb+kUKhEKic9eD4Q7QiLctb9pu752GQS6YzCUWtOK
	BAWPEPNkMW2O2jSTodvHHulI57AHWlSRE6XehLOr+wOhFH8DOaibDCwnxMVDQsxNF5CfjvmWSSx
	C7Hg0yZHounHjqSK38CnKh1Pe5pV9Putp7b1QA1KYFD8dVelWvRAdm5/+/fuATk3kzop0mrs9KO
	/NijGSZ+DPGR/SOyILqlyitkCHsJlkJOQSnJHd08JqGZhmO16XF4IMn6oTXMKDBJm/e40rVXiwQ
	24iM1IbS2qMcjumPWX80B8WeCI5y9qOC66Nu1G+Ywvn5fSYi/UlnQuW5cbCZzh3Q48zir8c9oal
	/0vxd8fP/o99s=
X-Received: by 2002:a05:6102:6d5:b0:7c5:4da3:aefb with SMTP id
 ada2fe7eead31-7db48fbd7d3mr609587137.34.1796805208843; Wed, 09 Dec 2026
 00:33:28 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 00:33:28 -0800
From: Mariano Ignacio Baragiola <mbaragiola@linux.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 00:33:28 -0800
X-Gm-Features: Aa3M54q9IXS-vvKYTl42i1cJrTBwbl9Y6k7894YKgHN08Xp5fGQxwY3ApOLOU4o
Message-ID: <CAEEjyQDMPn9F5sWsGYWPaOkE42vZ7VhVVfUjquRRC4J9XZEE0Q@mail.gmail.com>
Subject: [PATCH net] selftests: net: hsr: reject duplicate ping replies
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	shuah@kernel.org, lukma@denx.de
Content-Type: text/plain; charset="UTF-8"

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

Fixes: 40b90bf60ce1 ("test: hsr: Extract version agnostic information
from ping command output")
Signed-off-by: Mariano Baragiola <mbaragiola@linux.com>
---
 tools/testing/selftests/net/hsr/hsr_common.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh
b/tools/testing/selftests/net/hsr/hsr_common.sh
index 1dc882ac1c7..9c94597b0ac 100644
--- a/tools/testing/selftests/net/hsr/hsr_common.sh
+++ b/tools/testing/selftests/net/hsr/hsr_common.sh
@@ -50,9 +50,10 @@ do_ping_long()
		return 1
	fi

-	VAL="$(echo $OUT | cut -d' ' -f1-8)"
+	VAL="$(echo $OUT | cut -d' ' -f1-9)"
	SED_VAL="$(echo ${VAL} | sed -r -e
's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2
received \3 loss/')"
-	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
+	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
+	   [[ "${OUT}" =~ [[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?, ]]
	then
		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
		echo "Expect to send and receive 10 packets and no duplicates."
-- 
2.52.1
