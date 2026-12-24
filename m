Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095101;
	b=apXnLoyzpzRE74TqGz68b7WvFcBZx/iJZxE7lcVvBPqoY09z0JLD/x6MlaE7f3EzNYb7
	 Pq3hiOtex2jO7U6Uac6z6P7CgJ07ICL621ItHhYliKojXa8Zjg5v3yHPn1zr8wi8Opmao
	 AV2SJtdXlM/midGI+S11geHADGF7BkkY7cuOoM/GM5uNZ4G1KoJc/QrfveNo0d29c7265
	 pdvNS/ryFA9xmZ6zhGtPIMqFz7zX/wuVeqXChJpJRSrrjMh1cUyyIPfDd7v3g8lA42YkK
	 nE5zCrFl7wj3ujpSPrtiDvmo8m+D3dk9+SvsW5s4teRiIOzYAhtD8MhBGgYzv16KXNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aDgdFNsJREY3NOjMZWF12/orjhVnPGzJ/bWwlGhfd0A=;
	b=dqPYWL7Dp6m3aRLtjQzUthHKIs7JgI+Egsr0pJObewVWIgtwOGQUXqWTvdkfiHUwL2Ox
	 G6iIj8MoZPEdAcBBkTH0P33w3XmXJ7DxAIdm3MPHEgsJs0OAgebbLfaUixvbHOtOdWb1H
	 lBVIK296OEJg6Ta4XqpiAVVRSttjyGeZ2kWSoFLfumye2LcCFrjuvpE4hYTFuAtNRXe43
	 JBGQPaTOfGZWHohHXkUuLYVVnsPOUtWuT8OX+l/RGtIGqcMCL0RXb4RvkoGdCLDrCzhW+
	 Pd8mVFeO7I1htOlcVLj5Z0aqrvAyRPjt+yc+Rgkwxv+XkQtRctpQpu6yXsx49C4fvxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6a6ji6u;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10544606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10544606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6a6ji6u
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1589194a91.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095100; x=1798699900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDgdFNsJREY3NOjMZWF12/orjhVnPGzJ/bWwlGhfd0A=;
        b=k6a6ji6ufLKJPgqcMj44qMKnQf2zYBkcXvYruA07wwJcZFmV3yOHBNcKPKFlr9RBdx
         ylYEeY+nitjej0xo+KERB+R0XV24Ti4hF4P09BoM2LsTry7WgAGxXOAfTSBMCH2q6vOs
         7banCWpVRGstMbHcghSU1AvM59KVIegy4oT+QsxuN7MO5j2eCeOFCeBWoTgXv/yNeTY/
         XzmfFz+MGusfyRH7JnHR1xy/c22/I6TUUGVCD1uhr2nRmfXfoOSQ8p+APwsLNAZ7xerX
         Or0lcNE41aTFcKPoWC6QQXvPfC/nJ2EOevwF9rbm6oB17ZfhvKDtP5+3vmRybX3wpDgJ
         f4Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095100; x=1798699900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aDgdFNsJREY3NOjMZWF12/orjhVnPGzJ/bWwlGhfd0A=;
        b=K2CA5Hq7rJwbF9G71HNwpwoDOvHJzmiG0s1no9o+p7pD8MoM3IOFyP5V64+CV0uVTg
         6vWaZQT2j1aRFeq5zBeWotCP4QwAYbBX2XHmKsM9xrf2NX1nSelxknk3qAv6fl7j4bKY
         FfUICpqRa3beTLoBfgfIxK8/5895J+YnAR8Bd78YrnPUzVKWvD4Ypw+yBjGt7ANZIDAF
         GTq0WIKoS4SEhke8E0pJeXR/+SkKfnZgbPr6sfIjo+rHG7yLZYAnvJvULP5GXnrLw70i
         xxfTVF4uPksENDDHV82QEZIEhERkttmtxP1LBvxQMBeJfuWXgvMdrFeqDTukwOvBMipU
         9PQw==
X-Gm-Message-State: AB4q+uG7pb3fZVsWSP5rggQ7CBs9u9hHMur33cc+WmIjyXvA/GSKDoL5
	PPyoVMCGqurbQ+bzfZ60ohvSgV3TDtmO4FpUuT6OwzUfuaRwQLdEskgN44GATDbY
X-Gm-Gg: AZFdTZdw/rqar2cmqoIVtay/Dy2Djhjyn5KkUgcLB2JZxiGGbmZ2IW3Fu02Ulf2wl9f
	XygNd9Dul/P6XoZtVTNyeJPJlwtChkf0QICGdLoVSsI2t2sCy7wF21aQsa4P+/W3Ma5SyUIgKIL
	kHDq2YmtKalQHcRmtD7L36rIL1n41TOwimvQG7wiqdjKuHx4Q3Kq4oa93NmBiezf+5XR1WlzPxe
	AaKpU78FXSAbvbZq6VdOXG3jBENFiJhlgAhzalMXeqUVeXv4OYx+PuP+1bjjrfjNT4iWQeOc+hr
	5Za1AFJlZTGRh9HnoD930sM6CVL1ivFOuKFj48L14KwKqEZflQffhk3hzz6hI6/aUMxWFLeyVme
	KQCU+opO55f/zSiqNxuNbW2Kjc6+FBckCRh5vGG8BJqJtDBYjtXGQOxC/Gwg3iwJ/8T6hY9GOuL
	rnDTEIUOy0MjheUjy/LPqigoRSN+/iJ2oXOAxCC+pbFm0iy/tUjqyoILW5ix2XKPSGxDUpeNdC9
	hCYobulCNZpo0hQSVYAj10mFms55JYIVPa5flAnDQNU3auQOlmuZqsK7L5hC2s54OpavsUsjQ72
	FNggUJtp+DSkIV+6dCEbY6JKqAeRWybLnq/8ol4JF2YEMOParR8LZKt5ROYNulBRwzh2uE7US8c
	IB1/IqfOw6xLYh8Fp0+uGxuo/+G6OkdN9wRwydLrZkvQBtslpznRLdc9RvUsjJmtF2fy+hy3tBX
	1vmtiueT0=
X-Received: by 2002:a17:90b:51c3:b0:3b9:ba83:1545 with SMTP id 98e67ed59e1d1-3bbbb44e525mr6643992a91.22.1798095100333;
        Wed, 23 Dec 2026 22:51:40 -0800 (PST)
Received: from DESKTOP-4GB49L2 ([124.70.231.58])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm12949507a12.17.2026.12.23.22.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:51:39 -0800 (PST)
From: Qipeng Ding <goodmandqp@gmail.com>
To: netdev@vger.kernel.org
Cc: Hangbin Liu <hangbin.liu@linux.dev>,
	linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org
Subject: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
Date: Thu, 24 Dec 2026 14:49:52 +0800
Message-ID: <20261224065001.652-1-goodmandqp@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <ayx9Xleg8a1r-CaI@fedora>
References: <ayx9Xleg8a1r-CaI@fedora>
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

arp_test_gratuitous() and ndisc_test_untracked_advertisements()
print [FAIL] when their verifier rejects a result. Neither records
the failure in EXIT_STATUS. Both functions then clean up and return
success, so the script may return zero despite failed tests. The
kselftest runner consequently reports the script as passing.

Set EXIT_STATUS to ksft_fail on either failure path and return the
aggregate exit status after running all requested tests. A later
successful case must not erase an earlier failure.

Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")
Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
---
Changes in v2:
- Move the shortened discovery and test notes below the separator,
  as requested by Hangbin Liu. No code changes.

Found during data-driven white-box semantic reconciliation of
structured protocol data reconstructed from standards with open-source
implementation and test code, using AI to perform the comparison.
In this case, tracing both [FAIL] paths showed that neither updated
EXIT_STATUS and the aggregate status was not returned. An isolated
reproducer confirmed a false pass in the kselftest runner.

Offline reproducer (from tools/testing/selftests/net/, before and
after the patch):

  d=$(mktemp -d) || exit 1
  cp arp_ndisc_untracked_subnets.sh "$d/test.sh" && cd "$d" || exit 1
  printf '%s\n' 'ksft_skip=4' 'ksft_fail=1' 'EXIT_STATUS=0' \
      'setup_ns(){ :; }' 'cleanup_ns(){ :; }' \
      'slowwait_for_counter(){ :; }' >lib.sh
  printf '#!/bin/bash\n[ "${0##*/}" = id ] && echo 0; exit 0\n' >mock
  chmod +x mock
  for cmd in id ip arping tcpdump tc; do ln -s mock "$cmd"; done
  PATH="$PWD" /bin/bash test.sh; echo "rc=$?"

Four [FAIL] results, rc=0 before and rc=1 after; kselftest runner:
ok -> not ok. Both pass bash -n. No live namespace tests. ChatGPT Dot
assisted source review, the patch and the offline fixture.

v1: https://lore.kernel.org/netdev/20261223020359.543-1-goodmandqp@gmail.com/

 tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
index eef5cbf..f8f0202 100755
--- a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
+++ b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
@@ -151,6 +151,7 @@ arp_test_gratuitous() {
 		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
 	else
 		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
+		EXIT_STATUS=$ksft_fail
 	fi
 	cleanup
 	set +e
@@ -211,6 +212,7 @@ ndisc_test_untracked_advertisements() {
 		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
 	else
 		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
+		EXIT_STATUS=$ksft_fail
 	fi
 
 	cleanup_v6
@@ -281,3 +283,5 @@ do
 	help) echo "Test names: $TESTS"; exit 0;;
 esac
 done
+
+exit $EXIT_STATUS
