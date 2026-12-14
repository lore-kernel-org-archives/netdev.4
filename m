Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226084;
	b=zZBeToEgSuI2LI14LC6R1FmR3Ocg9B00gnAnGQqLAFrtKcbs7ImRINb51gOwIzonao/Y
	 5lzHqIf6pV/LGGRoi1C5ZprOf1p3b1DLTguxD+DGpyD4zx653E0/pcWpnI9Rjtm46bEp8
	 mUfcKKdgYkaSwHhgFT08frLKAj5dECjJepAjDe2oVbE+ZfCMySAvg6uqiYtjOOpfWG3AL
	 j+gtd3+N/VpqV76Pi3MeUluOyWCoO2PyMLITPJG/McVcUz+DrmuZ3nDLLZaix9Qn2bASm
	 k6kFCYnFp5q//t60SXDi55J4kan6bnXQ/1KLXY7vVVuXRN+25LPqeNMbnWcQ0DZK3LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
	b=TNxaNwJ5a+JX1YcB/q7QwnKbmDonoBOttGYcpD4DjV2oJ0bTz1iYwTFz9fS0LWPpGGFs
	 ruj0Aft43v6WfU6NkvWpaCCxLy/Xh2kWdXZHVz+dLlU7b56nD6/WWJ6+j446yA+AnhVM8
	 9JGHAFAM1Y2zpnMRzQSLPyP3oXUPjTSkKWBgjFreEeP7mWvsxs/alP/eF+rtTRwk3VH88
	 Ll9Fjg//nGjKczI0j9YZKcc/7w1DLHPeI5pQKDnk+Mn5DBltN0YBod1+9J5/uVKFeYJ/n
	 BvGUHInT5+A+wtj02HVuDX5NuFShcIMJDVU+w5UYNvNTBOpuLEdk9ZcuO9W+yN0xTxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cozIflZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FD4606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58FD4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cozIflZM
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3617780c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:28:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226083; cv=none;
        d=google.com; s=arc-20260327;
        b=QNjfccIThQvc07XqPQbutoWyf5FbMQpd3kyUP1q0xgpxFWLoamApuXdfGpItwsU4Bj
         mrzZeoeQ7HGXMt7J/SDg05L7aPg7+qV4vIIbYorFNOxUYT803yVodZ2g0lr5i+ue54RI
         J0vhFyCbqIUp84bZQfruN4ghFxtAxHUUU178MtDWxb/lg7BkyrnJBEy5/vR/uJVCXyDm
         0zr2FLzCqUB0GFhC3kB1JHXJoy2FpoY1xpA42XYt3GfJx0Q4EPyTMrmXCyR6tYOaAf2A
         2+0EIsZMaCNlrWhRzHvIxS7QJXB4UwYdjcx+DiNdGxaLIVmhXWVB5ajQy0htsV17rZo7
         9xUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        fh=SG3rzaV2uBA0YhZnmxpnb9l6pqjhjsT43QL806qQOQ0=;
        b=be5osVlBTh8gRDjYbC+NUepga5Y5mNZlqW4xmawJbI5wjjCqgRa3jEjsqpv9+Cn2D1
         fmn33J7PZfWt5Ia6wgKPWbKwM9QIAUFv3NvbYiM3hLWo6l4EBjLxA9uedIXbVG1ek4vS
         GhiJ8A/skxCxZqv1FcNA40JLjalgsuol9IXDVqIRyqKFB4LRhJh7JzL1hkWKwvPns4Gy
         X6+7pvmZelqbBaoGubPKBXIXCr0eVSslsF6ptHNd1kMYiBHTXFE3B7cpXyd5qvwvK/lP
         FcRR5bDJJ2UOn0bVm5KtT6dR+EqCSyYtEggzQrtF5dy2OM7Iw3nEDlMuNDNKmpE2GpA3
         a7SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797226083; x=1797830883; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=cozIflZMOAWttKPzjzkC/mrQaI/KgAnjg6H7tp0Pfp504o5D+IlfvtRmpCxoOactod
         c88yePDym4lFIZT2+thk0XalWD+V99LmKTnWrlc0DSt9mAnBixmSp7U9oci8bPeg2oNe
         fg1oLSNgOlSCYjwZ8/CQP2r8+WT05nkXsLIpjBstj75JkkVH+6+b++S7QReWvIYXYdTB
         sS9ZkKJDTHpbTzvsxYa0B7qYuGFt+LRw7vgA5TrtRC5JrJI6lVjf2KvHGadVQiAZnUWz
         JSn/UfSNthvyn5o06WhEdUE9ZgKpBwdnwVcPkLnZl9hxrBxEp+IzoVvQGBjbdhyjbNRB
         LPNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226083; x=1797830883;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=PVJl8Po3SCQcdYYwntGQ+eWF9BEjZyC7fdvCP64OX0upKV+bHMYNiSUJ/WXfU7rABo
         gQRC+rBZTLE52lRhNb36zg9TB2kcd90t8SAiqOW4zSD1iJ+DyjHah7IbfPKOOBC6HRZu
         iQNOXUSyNY9bZB6l44JdZ9Le0HQc3y2yDfQyGSzveVjxsLok+kl1/sO6SMMPfdbU9YGM
         6neTYYbJMOPdYYjFnqwOyUYMfOlHBOZlsRqVi9F4pv0vOcnADC9fUwzjS4FYn4vJauec
         P/2Fi8Lx8I3ow6ssHzXBdmfJYqUYKufaIbJWH19aa7fMV1r4KXwn2fj3R8en8YuxeDsY
         6r+A==
X-Gm-Message-State: APuU4Z9bd36bZtfqtwn9DNFQrGOCYwXp8rQBYc24FlXlXk796q9ccYkm
	reJ72CEVI3dyoEY7QxOPNLkYEa+q0b9+f5ZetxKS+lEMlRFrVPfuCtR3szCzFjKIzgGdo1GFUOE
	wKemnnilSruCspqvlMaxd8sGlIExdFr2ymlqVCQ4=
X-Gm-Gg: AZFdTZeuDtklEYOce7E+i3Ue/lO+rnDjoXkcBjzzt2WeTExHy8+GSQGiBQi0dHHhRzG
	rfTbiEsSZO8Vp5X7IjJawzOuCYzXwEbDL+7wB5emxcjy/TLEqomz8LSzWsamYzriBO6yZwdGWS3
	oUBFp5WjVCGDBy2R8NtuaWppw5uaxIl2EWTRmNwDXeIQfhbohtMyz8CWz1cv1ZtHLHshRrIZVEq
	9mW0JRu8rMwU1oqwz591oeAvC7GvWYaEvL1/SF0jqf88ar925kwnaESL4mZxxFlv+4WdnDpcyPP
	y13WElphHrCgUwsJ3WH/JUMmB8p98oSl6FBiG/XHQvwk+P7LDlrcpGXPI5VCT3+rsqmvqf7jF58
	CG52MofPA3FzyXvI1aefit1K/2VypCFvEM5yH77jG7dnv42XGqPaDud+SrvUbKMHDll3Em6O6nz
	NNvEM7
X-Received: by 2002:a05:7022:b1a2:20b0:1b6:2f81:a99f with SMTP id
 a92af1059eb24-1b62f81b010mr2469320c88.12.1797226083262; Sun, 13 Dec 2026
 21:28:03 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 23:28:02 -0600
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:28:02 -0600
X-Gm-Features: Aa3M54r2gzDEJVr0BZ7tNpX1wQ8OfBnPmIK3QSmHC44tx2-kdFKC-ptCnQSopMU
Message-ID: <CA+TLk-6Gx0Wwty2qHvGSmtnmMFZhPev11PCHaqJLVA8rx3jWeg@mail.gmail.com>
Subject: [PATCH net] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

get_rxnfc() collects ETHTOOL_GRXCLSRLALL locations until the
caller-provided array is full.  rule_cnt is the array capacity on
entry, not the number of filters installed in the device.

A caller that asks for more locations than the port has filters can
keep the loop running with RTNL held: cxgb4_ntuple_get_filter()
returns -ERANGE past the filter table, and the loop ignores the error
while the index wraps around.  The command is available to unprivileged
users, so this is a local denial of service on cxgb4 ports.

Walk the filter table once, bounded by nentries, and stop when the
caller's buffer is full.  Return the number of locations found, and
do not dereference a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>

---
Compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree.
The patch applies cleanly to net 3caa9b7e43fc and net-next
a53bed0517b2 as of 2026-12-14.  No cxgb4 hardware is available here,
so the hang was verified by code inspection only; hardware validation
is pending.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,24 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
