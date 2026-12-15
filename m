Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363867;
	b=bFOze7PFUU86OmG5F2zlD9rMBh0jTzNgfgzRC3FuwPgdqCPUbxqXTPqnmZngNhApnp89
	 AOEG4MS01n3Jz4fm2SG8DvgqnEgosHxlCucqXzVccXVBkimIxEENNgbcr98AZpQSgbvvo
	 FE6kVE303rNwUI/Xj9RflIBrBAu0WZEvfGBXvkJJc431MG9FA4ZvApN+ef4jOEPlHeadj
	 PTvyz0OtkZfD2aVNokoJ/WlBamyqHhrVYPVGwIFMOEflqUz/3geLE5mufhfN0MXfWVOnG
	 bg9dmnofzhk1UX4hzN1zlliHVEzS0KlRlEXdSsVP6OQI886n9pVGCa3Vmy0mh9Yjclw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
	b=pflYAJ4wdD42Gs4jWsB9GndBUwDJZ6BgY0F0NzW6acWq3pD3V+jwXif/25LxF/qaGADy
	 TMEFZwVbYZrt8D8iGzOuEYgt9BuZyjdpS0vsDX69ujbPxCw0/XV/Id2WJb/Hon2j7RX36
	 DHSLVv1dlcHKb6FLxQk1ObYPE8l2c9+Bxcxufk5EtsifJyu2hcbvPvFi7OY8Y9MFIIMZS
	 obYYRO5zhl+nZDg+XwrGW6HDAPMUbTSP68al1q8W3sZ3UZuzX8GdyAXZaWAIqxjRiRg8z
	 5pDCRXnGGnwiw/eyVox3Nd8RtQf+p74bfz5S1aLTlLzwoeZTVbZEG1/B+Nzqt6vprXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jaov4bao;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF97606A33D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF97606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jaov4bao
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so921078f8f.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363865; x=1797968665; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
        b=Jaov4baoOafg23f1B5dYUNrS8lu2baSuQdXwlz62ZBjvCbFFrXdOdMUnMxR1+Pam9Z
         Jzpy5OwKnyKX+5GYcypEuNjXjJpy/oV8HhYfepZNWQ9gt02y7sribZDErw0VkgkwaFDW
         b38fv4aoIpDmdvlt/exqAd4uSFr+0b79zF8qk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363865; x=1797968665;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
        b=GVz3YgPQPA8TZIMVXD/DIkPc6Mh8It1c8CsrTL1Z1AVLjVcHXcv3AQlNrwTvEEMvOG
         Vv3Wo5LeuWf2EHpbi4vGmyIJ9CYoE/NPHOCNRRtJZV50SfiaUikbHqyh6OGQuWMRxn2F
         lRpHJks8UDGCMEWHiJ4lMZmfI0dFMGniJMN3XP91FLSFGHtrXxMiH0MBfrNp5zQKsnu5
         ksSibnYy7hly8rOdgNkKLyaBBU83dfZ96RcmoA+diZSdKStSV9THkXTjhUh/m0fv8S2M
         sMdxib4EX5qsl6gkJYSlpU2EKBfFYig/lC816hy3T9CJrnCR24HmOi3ADxlEQ81vgVD0
         Z55A==
X-Forwarded-Encrypted: i=1; AL+hErFmCRKfy44TQaO4OLOnMf0bYVVn+m2gGLl1suWtUKcf2BiqhSwGPfFiM5ZXWgKyOYVeOE7TP9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uECFEVmS3SLwbTwFcftjDEzZh2B9vVoN11ue42IDkjcXMgId9NO
	CxqUdI9UMSlszPPGge+Ub9UihQ2Hao3fOEWQGd5aKyvM7sKp57LWkMK1fBess53b6EE=
X-Gm-Gg: AZFdTZe2+Om4sD55XuzkpHijflvoyo6K2XOvPYBe+sijY7MdsL6To8ev6ntu1P8NZmZ
	XDLCh+iFTX3zv4fV5/LpF4RiJhfyx7ghc+HoiwYxkK4HL0YkKEknDIFHkAUXj/5D9BbXD7Nai6S
	2ZKlBrORDE1WA/bS/ymw14xDcG3TzwmeCLIBnLzKrbhYZbYuBUoYpuI2fS3b/9XcDyLdTC0KiFA
	vbHl3qd7MxsJ0xXueDIl7huX1rmE8TZN5ZkWTbHIgE5DPDZHuidxddCJ1UghDQqrY/XpdGhzGnQ
	J73N5E49bkoexAOF77nOqIcjcKmilPOcGa8ljdPq9YsSFUoEALRS3vN0T2IXbfEtLRLvCn9weUQ
	ScuzJ67kQZWIHOoRphflMwb76SGXUGGBSaAdlksCCrIHRDtQRAxaFSzsYevoxXc/cqH2KnnfOMo
	04M3L3rYyq1zehEDS5Ib/R9b+1RMokGTHVEPzMn1MM5JrsztgazfhqU0jHWgy6e6f4KQlOPj9lm
	ifxwuRtzjCF5rKYvxGiY2JpKXlMauvks+Qg89O0egsjWBnnc1JGeTUDHgnSLzFXWDpxj7ffI2qT
	ZKrWxTXB63ynGxtjUlrh+YyNamzX2NNHGy6gWTbI6afYA6hfYmHzAo1/5YSRYwByww5D1AcQWCx
	J3FFhvg1ca6HH+ETvDjONCZIHUo3VxLAhjpGCBGQHQp+eVxlTpC5q34llCS0s2ShxxKyUA1QbFN
	i8MKMB9n7YAplSS8q3CfVCDDYqF4PS6ZHnQxLnFrf1POuB4/U7fbgMCqAiKrCgVhG8GmG4cYOI5
	V6fiuZuV1yHFC89wYyLPzi+gnR252u1ni1a8nlo0n0JxA==
X-Received: by 2002:a05:6000:612:b0:4ea:2b86:794 with SMTP id ffacd0b85a97d-4ea5e7a2820mr589405f8f.53.1797363865383;
        Tue, 15 Dec 2026 11:44:25 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm594030f8f.19.2026.12.15.11.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:24 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:22 +0000
Message-ID: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 2/4] netconsole: show the console of a target in
 configfs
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

The console of a target is called netcons_<index>. One needs to know the
index to find the target in /proc/consoles, or to set the loglevel of
its console once the per-console loglevel series [0] gives each console
a directory in /sys/class/console.

Let's a read-only console_name attribute to each target, which shows the
name as /proc/consoles does:

    # cat /sys/kernel/config/netconsole/target_beta/console_name
    netcons_1

The name is chosen when the target is created and stays the same for
as long as the target exists, so it can be read before the target is
enabled.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 54b70ff256c6..d208c6dd47d5 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -1011,6 +1011,13 @@ static ssize_t transmit_errors_show(struct config_item *item, char *buf)
 	return sysfs_emit(buf, "%llu\n", xmit_drop_count + enomem_count);
 }
 
+static ssize_t console_name_show(struct config_item *item, char *buf)
+{
+	struct console *con = &to_target(item)->console;
+
+	return sysfs_emit(buf, "%s%d\n", con->name, con->index);
+}
+
 static ssize_t ratelimit_interval_ms_show(struct config_item *item, char *buf)
 {
 	struct netconsole_target *nt = to_target(item);
@@ -1796,6 +1803,7 @@ CONFIGFS_ATTR(, release);
 CONFIGFS_ATTR_RO(, transmit_errors);
 CONFIGFS_ATTR(, ratelimit_interval_ms);
 CONFIGFS_ATTR(, ratelimit_burst);
+CONFIGFS_ATTR_RO(, console_name);
 
 static struct configfs_attribute *netconsole_target_attrs[] = {
 	&attr_enabled,
@@ -1811,6 +1819,7 @@ static struct configfs_attribute *netconsole_target_attrs[] = {
 	&attr_transmit_errors,
 	&attr_ratelimit_interval_ms,
 	&attr_ratelimit_burst,
+	&attr_console_name,
 	NULL,
 };
 
-- 
2.56.1

