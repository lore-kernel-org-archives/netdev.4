Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363871;
	b=u3fn/kO3aPx6EzlukLnHhnbg46475/BhOF36hICAZhXNqnfLcpXKhETEpf6B7an2Bhzo
	 j1MtwaDOZbe005B8mD//yHtNwrFF/b3BjtKJ7fQPqUTxGxdYxl0o9TXHKgFMRxogR0C+5
	 aFKnPE8OjFJE0WulcKR9m+CgR2ZiW5E/u+uQB275X8nBBxgWsSj1f74HwbWQkLZHQz+aQ
	 oRr+P36HQon80S91MNq2zWcJTyjDn3mK/RCewr0hTl0apa2zmxkn2toZy4q2EOyEmdTx5
	 q2/YLFHYZo0RruLhIuHJpZLj8oyk0Dvt/LgoTsiB6r3kg3z61f7SsQqg+4qi0Mv4NJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
	b=aDcTvFokTJlX+rh5EfaA0oprDaA2PuoYg1etWd/0vsR7dlGWhBkRIDTSQNqZIZ+XpMjR
	 JDrva7CsdS5685JMyXVwE/nOZLTnUeraZ+horKRTCcfT4QD/hMj4YDPNMVn8oGiEnsUxw
	 SdQvf6ej60oCtZYWnDV6EL42O/3uxqoiKr338jQQSFbLYcQb7bVYeWLqYo0lH0kd8tLS3
	 tGmMQ5PDKC30trbm1oWGR/Tla4kgXeuwFvgWfX/1KmW2yqsmVQJRCxa0d49bOU1+yVT8N
	 7ph8gNNj+c/9r2ZNuj7h6ZMZD9xDVf9+e90HyBuzAg8jv/8aZK8Cfv7VBbsFZkZn7DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=g0Dnfo85;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E556360A261D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E556360A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=g0Dnfo85
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so9444225e9.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363869; x=1797968669; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
        b=g0Dnfo85oLD1LjOQlRXIbVc33a7VhtMpACpzK0uEiX9CbZhUWJz9KdT9YBOhHIoWiK
         37Z1jroL6Zd4kVhDfi5ZVPEOlfh7JM6cDSkcVOcutsDAx7xE0CE/tlEz4G3p1+PjPu7n
         XqHDafOxFJmCZ+/Vxa0vFKb6A0KJkqRtPHLLU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363869; x=1797968669;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
        b=lZMsCNlY/l1TmAMO7Scbq1X7/wPnzA8i1wuKGdlU/kubs99TzHX8yS3IH9PBPi0yWy
         K9FmQvIrOdiNOKyxwc7f27mbO7eNdouHdpl9KE0OdA5HRTABJOURYG0BxAYPbVSevUoR
         KhT8Ir3PNBTQj9YgT3G0YGp81fsO4RcMRv2QILVf+FGCu3qOPsjEuxgI4k38ukXvxhKW
         vSMJvP9XqgLHlS8QKJTEtFSGKqUo9wONZPE3mD8UhD9M7D4d2Uu8dfMQZT1uFW5O//kV
         t+rLd753K7mSX8fgJqnTvh9e+ZtryJiDvdqW0ajcGo5npRdI7L8XYHwLhONDQt/Db4mn
         2avQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ0uFohYEuH9XL1xqu7nTg0UK3BEtx5j4kVwm+pfp8JEh3HtPQlv79qKiXlOpwYTqeId4In1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH+1GDqMAclFh4186eqxnBORk5Ym0MC3YmQoMk0hVXjWgwQaDg
	U544wpujFuWae7f8qwwCWCAxe3i//M5c0b0R4+5bml2mUzsiqjhAk7AEzcJLRwexFX8=
X-Gm-Gg: AZFdTZf5gj4XgToV/0GBVvV93FiEBuUEpBVnBTCWzbx38c+n+PS/MRVZejkJYI+LrPi
	o9zksG/8cpUwRs5CnwJcVmxE5tu5KLZMtYSTef2vCREeGvTshdVE361POBP6KXokPEsXo0dMsWQ
	fpJW3509zMVr/cgDy61xcDv1sDrASnCPOt6sljwQN1+prqy6nB+BU7740haW2agB+Z2WXWwbqsf
	xRZ23FYPz2FGRbDwC5233wCSG32MhTZ9Fcstyd9L+PusDFKFgYZir5K2m+N8K9xTIS9Np1IyB8f
	G+V66Ssamshn2uHQZGCFO99Bd6QKq4Xa3WgJNHfO7nrIQc06Mn7v5maYQLpplb8QoJLTN3ZyWR7
	jdBP8M8iMMX6LN1hLbEGb+wEEUPT8Dtkx0sMPb8zbptyeffonsmJB/ZozXN09AvA+XRoV6Hzgks
	mDtCc68PkOQd/lpYQI7AkAywmCDoC7BNGPiIQnP/bDw3VZnzFyicNqEzg3pt/RUMuxK2wQROkDp
	X2qPkfQxwy3nSE5V86nYS9AqmKYmZvm+pGfFkEiI1QYcUiLX13C8lH8WsF8iYsVQo1z9HxHAKQP
	FCPyP6ZMjvB+zjB985XeIi5LAbKAY7Eaxtt6AC7IqyslD0ydyOFBDhg+P8PEWOolh0bkdEkMvfh
	v0aD9IJGh4i34jLaeUOdl9cha0Wp1vHxibywUxiFf7I8qQcqGT+TOE66QCj0/W7Y2UscFoU4E2v
	RsxugMjJQNXQQpdax+LVuqK5F2Jk6NV6Cr5t3Rfv8OwPJscVzKNNPG98qT9V9fnnWHtmAyj11i2
	3wmjocFNQ1tbytI9j9Zw9TDEEroYgIAatL0ar/6JutW
X-Received: by 2002:a05:600c:8b5c:b0:4bd:8c73:a94 with SMTP id 5b1f17b1804b1-4bd92d0cd6bmr4815735e9.7.1797363869253;
        Tue, 15 Dec 2026 11:44:29 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm511358f8f.28.2026.12.15.11.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:28 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:26 +0000
Message-ID: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 4/4] selftests: netconsole: check that targets get
 distinct console names
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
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

Add a test which enables two targets whose names start with the same
seven characters, reads the console_name of each and checks that
/proc/consoles lists that console exactly once.

It fails with the first patch of this series reverted, when the
console is still called netcons_<target name>:

    # ./netcons_console_name.sh
    FAIL: /proc/consoles lists console netcons_q3GAf8B0 of target q3GAf8B_alpha 2 times

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 54 +++++++++++++++++++
 2 files changed, 55 insertions(+)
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
index 000000000000..ce6bff4d5461
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
@@ -0,0 +1,54 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0
+
+# Author: Chris Down <chris@chrisdown.name>
+
+set -euo pipefail
+
+SCRIPTDIR=$(dirname "$(readlink -e "${BASH_SOURCE[0]}")")
+
+source "${SCRIPTDIR}"/../lib/sh/lib_netcons.sh
+
+PREFIX=$(mktemp -u XXXXXXX)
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
+for T in "${TARGETS[@]}"
+do
+	NAME=$(cat "${NETCONS_CONFIGFS}/${T}/console_name")
+	NR_CONSOLES=$(awk -v con="${NAME}" '$1 == con' /proc/consoles | wc -l)
+
+	if [ "${NR_CONSOLES}" -ne 1 ]
+	then
+		echo "FAIL: /proc/consoles lists console ${NAME} of target ${T}" \
+			"${NR_CONSOLES} times" >&2
+		exit "${ksft_fail}"
+	fi
+done
+
+exit "${EXIT_STATUS}"
-- 
2.56.1

