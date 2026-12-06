Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595462;
	b=ArogfcEEE6ISTkcGm1PMdtPQ4Cc6rARszklBLaUwm30nBrGQ5wAIqOTwP7fpa11tJVsi
	 I/Q+NNCdMXtLeMQSXAxHtvSeA61DOxRUETUeRO0aJP3cgB1LAnJldjTSDh5eU4oM7iShJ
	 2gV/O0eshyxe75E3Stql3jCdO+9MzSzPmzUIalwapD/6SWDbM3yqppKo5K8xTlh+DU3ZS
	 nI/3RjV0Sdo82zsP22+oyoUkgKlMi+OQMyXuMY6aWHF8OerDbAHOePnMexRbM49KxvSoG
	 tigzRwX0/D7uyrOArua+fxfHFVn620YVA48aaknPCec28qQZJH4FLxomrFjnEZocdVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
	b=egXNE52LdU3GGakPWY7auC/1jKErI0DW8x9gF/5RXjzt+kdCC+rp6olJfvulVyt5Pbwl
	 l4izLxgDDrASokdhnghGDS1zQHIqk/6Bgt4QgBhqXSTsYOJzuEmqkYqHc/N9P/fDLIK/I
	 rRsqC7C6whDSRyUO8MOK+fLvIymVfKkXpLv5UVBjLiLJn4R6aXdIVK2yGC+hW/oqaLgCo
	 dPMPrR6qqpS4fx/jrFD3QwOzmCw6fsjfQumyXo5FEubAGHeiCwq6G3YM3BTrI/DHNgAH4
	 kphfM8+gNzAy/zgwYctIb5yQmjZhvSGiqCgjQbUYZhkFI7zRl01uNWrG+a8VXBP/WtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TPcB8Exw;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFB0606A33A
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFB0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TPcB8Exw
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4cd576f2aso19456537b3.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595461; x=1797200261; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=TPcB8ExwBEKLm1dkFwIHVXb3sS/6Uv+HqxAAN3kJxUFwWqm84B32YL1ebsgT8uAR35
         aPJ54OZ6feNyrmfE4cpBlT1CMEIOtPOU3O+IjgsX9XsrtWJCsYIYFnYhBMQlVV/QwIy5
         0HrBGBTb/SDq1q2ufFUQfM8FxJ/OS79RltwyY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595461; x=1797200261;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=A0nlErjReOxR6DqeeK+oblEzkyCOtGY2V5qV5hy+pCiyiGvt50A72WtomQ4xCXUJzl
         MMBlzeArc2C0c7+z9Dck7msBEfW3/D+ATmfDTRKym57z0dbYg5d5+6TXTLtqd46IGGq1
         hnlcz9nh5LbRcITB7RgF/Q9IDwZpkYsB4UaMyaPoNyRplKIMLrWfcF87o4xv9dikqfw9
         4OShPtgdCrB9952rVHjQNv27EObUPuVwPsqHiO5HOoj2dnOS9ku/FwNXItNkjpIhgwOE
         +ul0mpTOpthKrgCy51g9DHhgQwpoGvl9X+ih2t1gSnUFLLas5tWbjyvi3YpScQx6meX3
         OKAQ==
X-Forwarded-Encrypted: i=1; AL+hErFFIEICsvRQwzPm4HfwjFZ04P8LV00ChdvKe0tTLsmxFLA4IUZyPqNF3iohb7QxRSLmPao9a80=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2FNXLIFD77jueX+EbS1Rww5cnHVLji4eiaVPCceQqAe3qNcOW
	a2mi2nd1hvld9EVdtuzdLIZAPJGM4hq+DsGpiqxMK6HTjIsnbfsVHeX97SygW3gyMWo=
X-Gm-Gg: AZFdTZcoSD7AxoVLHaXzeZC0ojR1LR0Cq6ggVwzoWao2A3lamtj9dJrBu+DX3Iq9pTB
	FYqD3txq1gOkT05N4EzrswAPc9Ym7ZDCSurtKyhv6TDkr1euTWBP950YWQYY6u35G+4xSmdtZrG
	vg1AVHAIS0pkU8QRuGyohL3tsZ0C1rdycope4xCVp4euZCBqJXFyHq8J7+LK6L6naDeGJQaWPUk
	l5n263z1axmbkGhVaMepPWuwKGjyaenzJs3uFe0oD8BwnlEZbrqi2ovxrDRdYtkxqmcwVo3ykXU
	rB+o4MsQEB/+M0JwJBStictuEf6peryvAjBUCDZC1hkmWvn4ewLX2RGuZYR7GO+lUnWGD1Q7VOx
	NcQDXfC2KJtDSyGZRt8TYq6oo6ZsTBAe4Jl8agbP8DsRLpxSHGZFl2SyXntb1EeThPJSy3Uzr1n
	FhSle6fS1GSEKLOJTwvg9QU3CrHAHx+ALxFRCEhzAnTZmR72WN91bJ9mFEETjsZ6iX3+/uWj0gN
	MvjY1JFzf0k9rvmQYoE0sbySX+N5KIcErNrRSjF0j5ZbHZTGHuLVag75lJTVeChTJabnlZZhmyA
	Qa2d8DfvY2JgoMyBli9EOoecHIdbRueL1FlcWrNrVRidogvBgFJdgFFqY1+y2ALrnURklQVjlwq
	WIAHGcF7zAWAYsGnpulHwyY8k7ynCa9FISw2luFH2drERWsEh2BuorvIcA21aGy+gkdfTuH4US9
	2MU2GwoSDbRUGL46573EqRrCWUS2KS9n1NN8D62Ez8qMqlLuGjiabnjdk+J8/kCSAEGzRLOVU6b
	m5TFpUnMTauFPfuCirZW3O2
X-Received: by 2002:a05:690c:60c6:b0:8b4:ed65:1f43 with SMTP id 00721157ae682-8b660e0243cmr37841867b3.66.1796595461071;
        Sun, 06 Dec 2026 14:17:41 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6603fedbcsm37586217b3.2.2026.12.06.14.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:40 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:38 -0800
Message-ID: <aca9de370a5c969e04b17d89eea5e51dd0cae0ee.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
References: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] selftests: netconsole: check that targets get distinct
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
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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

