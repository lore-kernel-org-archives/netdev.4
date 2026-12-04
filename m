Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414517;
	b=tLSMe/LUZjLIJ57btLHPiqbS7+R1oRNnCqNN5reuo15g9VUMyEANzUSVtfrC6BncV7bA
	 sIHjWakJigaeEbbzCaWkPQAttrSjv/RrGj96fJHCOivYJaOuZqyYjxtGSNfOD4d5e3pB7
	 eeONNsMgM3hlpxwXBInZWI/PdoipJPO/eWRNjyRNGaUfWbS9ueLp8sGqCftaiIuDXg9O1
	 A5193VtJ5dzZ90UZ97UiUfELw2pELNvnn22BHd2WrCE5Ku0mfkKEyBXmYn2cK8Bgj0LMO
	 MrU2lL8TWWTIKtIXxw22xoAkEJYm5cqS8Gf3WJvmiijG4vBM5TLqqfKftepSMXYNywQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
	b=3UHeus1Fim5FLKC1LKpnK1fffM60DBMyxv75Ke1+FBk2YdjcNhBCZXXUX8WDwOgAX0M9
	 w76F+KehJ4sj6Mt4BY3CR6sBrjc3qw/AAvd8RMlJBnZokxLU3nss6695DHmkuCvfzP6PC
	 dxUnfJG529VFJD4vgqmByvdOOGLObg8CvnPapwlb07Pu28Qxi0oebAvSycf7l/QNFoIxr
	 CKZIzo6UjLKV66lehTvngLOW1PdPlL8R8nmOGwqEh4SJJtJFgC5wXb12D1rJfIab6G11C
	 ndfUWlsV+gBPA+1mb9jo5F0OaGES+2AznpUlcH/d48UYoGjes5kYmXifpAZLKxJz0ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZEnIzGjs;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF263606A681
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 20:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF263606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZEnIzGjs
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4d6981c67so9334167b3.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796414516; x=1797019316; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=ZEnIzGjsH/pGvdiAKlpXrJ6ShZazVXTwWMV0Qq4fPBIlIpASNBi8J0YrMnq1SJth/O
         7js3a32lH6u9oMEnYmOFkMheqplShM4zeUDFbAzUqixpk0+PUJB+DPPb0YFCD15jn57l
         QJb3EmBAKRuqOjXMBqVFw8QI9C48bgz7pyqUI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414516; x=1797019316;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=ozkwU8rpVIE+YPeNKaBHpIrtfvrZU5S9woq7UGNUmMKDBrtPXj6yV3n5RIgEK2JiI6
         ZVxocCjYp06gy9zPZSmQ2dIDHRieA5u6V6ykP0TZPICT+iStaULls3dkIBhXEoVOpoYZ
         ROMVNw7Q72+Pydbcx/aWIU4kGoIYKRWmBBMbsQy3liJnCKW0blGohGwVMxOOfCFRkndM
         OlrzzmAoTcaNTAEmtDCeWgNmGs+v+NY1iGKywJlZvSOCVh8ilD1H1OtJlURq3xHoYz94
         QtdwNHo7VsdXcfAbypKDiWTEsUq618zY/LNRlmNovKY4v39hZgxIR7EGL+Kg12oeqraE
         qrmw==
X-Forwarded-Encrypted: i=1; AL+hErEd8B75XXvfcQ0TZ9r13vEC6z8oLmiuliv89s9gGB4iJZZw/fHHtrJdyKT+PKQZjFlS0gFo2pg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3kSG6vML2h6PZ/bOy/hpavGik5HuOqO6zm5YTpLhfHHGbQtuv
	GyWgfrWK+N9Gh+GLETE8n2tpeqYiyR1NqfraYq75ivozf9MUW1SrUDudgkPWdZcrHuc=
X-Gm-Gg: AZFdTZfFUTAcF5V1E106TwY53UEXW/feHlw28qK1y7CdfG/tkeW+FmkXg8KBD/A86zh
	OxplWicmlglTpUWmaHhcG3BJmuVVvx3dbpIFhGFhS4FjGFZiOv/bd5wKgnMbOJSILNsUny/NuzN
	4JV7iuPtisx4aJTwimSjGPAi29NIm2Tix2qeTvGGye1MAscEBaIFlDYsiYvdMAe4qhcr/ruXPTU
	PunW1QGNDWPycKQk6pd77lx6fxYdmOh8dvdJ3TOgDQClDi/Cw5PPsZ+hEgDWXNuUDFcPVStAHPU
	j0qhF7ZKh6k4rIbGRv2Ia1zXrepQBZJferSkOcQPO0eUXZQ/xJ7LxBvXwJ95XlEW467hx5sw3cL
	CTQSLs/GMRJby4iTF7k4aqN/ZvT2p/AF3tpIvbeS10H1vq2ZJBpVFcioa1kDZZidE2MZMuWJKG6
	01j6xaNgT/SeKVfOI7M+MzIX+qWGIZw38nm6ROXb5ixZ53L/yslthZGJyksAM65jTVpSHDGD3Pt
	0VY8smwcB7SgObU1x7oyoMWlyM5KckKcd4jhAySHtK5SSdQchPsnaj65+RKYskzgsYYeNnqm8I1
	n+qARtgk1tCbOtklkHQRi9lAeItlgdpaCYe5N/8CpZZlIu8/0Fy0QsHDBsNH3TouWY0LLODqpmL
	nbaHhHtbJKnl/ctoO5BZWO6Ma9Ja+ssJT+msaqQohlzDwEhXIFF4rBOhKiF8NwvNDDa2j8HpGu6
	wm8vUb8l8rf/VYlFFInisXWLvztOu1xYFVU57uIcnGqm6/yKBQ5EmpSxb5DP5oqIrdbkyOlSPc/
	nUJsqrgvWGyZunORrhdIWI=
X-Received: by 2002:a05:690c:3008:b0:8b2:edd2:453c with SMTP id 00721157ae682-8b660d6bde1mr17147787b3.32.1796414515830;
        Fri, 04 Dec 2026 12:01:55 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d567b0sm14346517b3.20.2026.12.04.12.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:01:55 -0800 (PST)
Date: Fri, 04 Dec 2026 12:01:53 -0800
Message-ID: <7fd87b4bfe8ce69ba01365405ab9fec80753ad11.1796410817.git.chris@chrisdown.name>
In-Reply-To: <cover.1796410817.git.chris@chrisdown.name>
References: <cover.1796410817.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests: netconsole: check that targets get distinct
 console names
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Add a test which creates two targets whose names start with the same
seven characters, so that netcons_<target name> is cut to the same
console name for both, and checks that /proc/consoles lists a
different console for each of them.

It fails without the previous patch:

    # ./netcons_console_name.sh
    FAIL: targets 9gqXFYF_alpha 9gqXFYF_beta share a console name in /proc/consoles:
    netcons_9gqXFYF0
    netcons_9gqXFYF0

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh

diff --git a/tools/testing/selftests/drivers/net/netconsole/Makefile b/tools/testing/selftests/drivers/net/netconsole/Makefile
index c7972a40babf..0a689d75aed4 100644
--- a/tools/testing/selftests/drivers/net/netconsole/Makefile
+++ b/tools/testing/selftests/drivers/net/netconsole/Makefile
@@ -9,6 +9,7 @@ TEST_INCLUDES := \
 TEST_PROGS := \
 	netcons_basic.sh \
 	netcons_cmdline.sh \
+	netcons_console_name.sh \
 	netcons_fragmented_msg.sh \
 	netcons_overflow.sh \
 	netcons_resume.sh \
diff --git a/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
new file mode 100755
index 000000000000..28a3f17f560d
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
@@ -0,0 +1,70 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0
+
+# This test creates two netconsole targets whose names start with the same
+# seven characters. The console of a target is called netcons_<target name>,
+# cut to the 15 characters that fit in the name of a console, so the consoles
+# of these two targets get the same name and only the index that follows it
+# can tell them apart.
+#
+# The test checks that /proc/consoles lists a different console for each of
+# the two targets.
+#
+# Author: Chris Down <chris@chrisdown.name>
+
+set -euo pipefail
+
+SCRIPTDIR=$(dirname "$(readlink -e "${BASH_SOURCE[0]}")")
+
+source "${SCRIPTDIR}"/../lib/sh/lib_netcons.sh
+
+# The seven characters that both target names start with
+PREFIX=$(mktemp -u XXXXXXX)
+CONSOLE="netcons_${PREFIX}"
+TARGETS=("${PREFIX}_alpha" "${PREFIX}_beta")
+
+function cleanup() {
+	local T
+
+	for T in "${TARGETS[@]}"
+	do
+		cleanup_netcons "${NETCONS_CONFIGFS}/${T}"
+	done
+	do_cleanup
+}
+
+modprobe netdevsim 2> /dev/null || true
+modprobe netconsole 2> /dev/null || true
+
+# Check for basic system dependency and exit if not found
+check_for_dependencies
+# Remove the namespace, interfaces and netconsole targets on exit
+trap cleanup EXIT
+# Create one namespace and two interfaces
+set_network
+
+for T in "${TARGETS[@]}"
+do
+	create_dynamic_target "extended" "${NETCONS_CONFIGFS}/${T}"
+done
+
+# /proc/consoles starts each line with the name and the index of a console
+NAMES=$(awk -v con="${CONSOLE}" 'index($1, con) == 1 { print $1 }' \
+	/proc/consoles)
+NR_CONSOLES=$(echo "${NAMES}" | grep -c . || true)
+NR_NAMES=$(echo "${NAMES}" | sort -u | grep -c . || true)
+
+if [ "${NR_CONSOLES}" -ne "${#TARGETS[@]}" ]
+then
+	echo "FAIL: found ${NR_CONSOLES} consoles called ${CONSOLE}<index>, not ${#TARGETS[@]}" >&2
+	exit "${ksft_fail}"
+fi
+
+if [ "${NR_NAMES}" -ne "${NR_CONSOLES}" ]
+then
+	echo "FAIL: targets ${TARGETS[*]} share a console name in /proc/consoles:" >&2
+	echo "${NAMES}" >&2
+	exit "${ksft_fail}"
+fi
+
+exit "${ksft_pass}"
-- 
2.56.1

