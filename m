Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991484;
	b=pU+35rvupJlupmpzZGaTfrHICvexxrTmLpY+jsjeT9P6BRduWJrlDZuSB5ojujhcLZMT
	 TzyiCIqZ1kTqx6EVrPrI3gHUdUgEcVM1K1825JmBalAQcUipF1gbIWaC9Gv4+kfbl7xgO
	 WAl40vmV/hMmwdpZYtatXpFx7HsfT5FPuJPRh2g8/Voh91QXzpHMDjDmAZ4/mBZOCHezy
	 wPV85mLgXgRnHKU7qSy3/AbS+Z6Cf0kWabxWQ5eY4H19nYmZP13TKdvIxS26frhY9F0Tv
	 PVB8XuuxCudohJJlrkqQUGUFAtpwt2lpUGzMx7TjYPc3Nkzvu1454tdUl2GZV4veKKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JF1LT508giwg9QClthOSEVI533dTWwY7m9yq4tWLHdg=;
	b=GJCTVjLzy27u0+K9M+CT/qF0L2Cv/he6DmaJyRFU95Rk70nMiP2GRZab57Kebvf9H3S8
	 2YarPmRkCrxKsCTmBGBjeHkWKoqT+p6R3PyLMNEc4psGeDZiMoZOnU5NpidkV94A9NbHa
	 bWtUlEQACy3IdVw7F+gKwcS6o+qYjNZVGtbya/XwrGvg3z5zqUs0vwTzltrF5nfJmoklq
	 cRrFgk0iK8QvOwUZrZhNguQrkuTqCTnca7NbROnF2jlnZ/uq+wEYrOk55h5ct/qfnz3Un
	 YqK6cfdRC6LodzpZS142MQta+/xz5ZCSi+rCvHaoWDsvv9EmXHwQ7XejbXQG4fAJ22g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MEl+0R4i;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC672606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC672606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MEl+0R4i
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f72cbf9d45so10671035ad.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797991483; x=1798596283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JF1LT508giwg9QClthOSEVI533dTWwY7m9yq4tWLHdg=;
        b=MEl+0R4iE+k558r6DmtaUWP7ax8yXelZIgTUB94TofoPb7kZF17v9ETwa0Ug3KA/Vk
         YzJXUGnpDhb/DAS/ZQcr7as95YDCIiwY+HfxgEP4f1JJ0M5nh0r+JwzG43sf3Kq1Urhh
         mC2z+4pixd43BdPkDaWU8PqozLP6g3y03T82EczyfntRXny+FCyePUDJSLDxaMOnuriD
         o7qJ1qnQkRVyGvMoX4hwKr73W/du6SN1OXSpKYmO8LZtTW11W5Wq6wCxWrRQuZAMuosN
         hD+AjYjNcdcPFdR0aU5VoMU845RXezpMm7yFDlgMjVD3utQjIYFX/47QQ3lWGvLfAPEK
         +/oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991483; x=1798596283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JF1LT508giwg9QClthOSEVI533dTWwY7m9yq4tWLHdg=;
        b=SZskwQRDbr7CCk7WSwS4Jz+ntVDFbk4e9CDRLpVwiafv5srX9vSdBALRslQV/kWBth
         yOGN+QCUduEc/UAy3ecKqNhT1ZADVVOAHY7kNFGZxabtponfcrz4KPxAtXui1/DegzKO
         ZSJBh+lozGp/ZXUzWwPk3XCS0Xnq8hqapRNDPu0/yyDcrm9nn+w/vpCMFk3/ZaMNUDwz
         SfoP60eTrhqwlKXUumXltEJCIRd4CGN8rXAbXpNiRnKfiRisZcqczHRwBNqB9Vf8rEar
         Y5SV/sbW17zdmAKCL+URS3YbWZAhlND/qzYu9NGDkOB9fbh4hBDEursy+7rfG7G2Y26L
         i41g==
X-Gm-Message-State: AB4q+uHhNdy9phADFf87Qn57DooL3vq1D+7vuQy32BOPQW6TxGrwq2UD
	2SXeNg/F0/eyRXBSD490v+aE2lxFV21VxrB+G2qVDHc7TdNoILp9ocReqlXpDfgK14WMI0ys
X-Gm-Gg: AZFdTZda7zb6Asluo8kS0Q56zwqbcROkuc4/o1LdLIJsvqiGDKrs9bQfTT6Lk91Opcb
	7osb8hC9OoTJhM42eNKW7h6NS0pTyC3VOOYp7NjpDBOIwFXSgf4WWNKqQu4Reb6UcqEmF8G6smD
	5DK6wXIRHSKyhb+KRx/2+RA7AUXByWJOP449063Kk9PBClCGMkOsn+01HjFRB0O0+DUcm5Rc5sn
	p5f2yjv/ECObzniRYP9uUK0KfeeiVyUB9LHXHSPRojPrLCC/ubAZKUcga+YT/cBWnKSv24z90/w
	29nBoUZ9XDqetQxV1v66plVyXd98anAA6DmOnQvFr/3JG8C+pEcHDPu9/rYA5gCc/+/pCIZK4CR
	TnEdl+3ILdxb4o40E4El3X18ZFcfJCOrje3Y/tqlwMb04mTQ2afWd6YvOhWQO2I36DATm6jXynH
	k3i+vLkiqBdd6g9Zdjl3uwCtyJxcDXhK8filFFQQcKWJbT1Uw1WuN84wphQ3cXgC0UmWHjQLO8/
	8JDP5lisrg1erKaHnwRAJBCg5gSx0m3u04TcfjBcYLNpG1J6kBoaVSWuxnkZ6pSUgjMHEiI2SCK
	5FGZkY03ZszqlsNdW267W2bjySjpcRBdap7LPSzwMEMtdsFZlOSiN4gElzuTMOIowMgmSXVhMnZ
	4+iszHOAFGqmmaq5IUR5VRkdRbvXFP0aHtm8lI/9cPNCF9PHOgUsosyDrC52CyOEhahWJ2iOk0w
	IcjYlMcX4=
X-Received: by 2002:a17:903:1a4e:b0:2f5:4756:5aa8 with SMTP id d9443c01a7336-2f77210f67bmr30588145ad.23.1797991482964;
        Tue, 22 Dec 2026 18:04:42 -0800 (PST)
Received: from DESKTOP-4GB49L2 ([124.70.231.58])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm47426125ad.8.2026.12.22.18.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:04:42 -0800 (PST)
From: Qipeng Ding <goodmandqp@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org
Subject: [PATCH net] selftests: net: propagate arp/ndisc test failures
Date: Wed, 23 Dec 2026 10:03:56 +0800
Message-ID: <20261223020359.543-1-goodmandqp@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

An offline Bash fixture replacing network operations with controlled
test doubles exercised the eight cases individually with an injected
failure, all-pass, all-fail, ARP-only, NDISC-only, and non-root skip.
The original script returned 0 on every verifier-failure scenario;
the patched script returned 1, retaining all expected case results.
Both scripts passed bash -n. Live network namespace tests were not
performed.

The issue was discovered by AI-assisted source review. The following
offline reproducer uses an isolated temporary directory and replaces
all network commands and namespace helpers with test doubles. Run it
from tools/testing/selftests/net/ once before and once after applying
the patch (no real network operations or kernel changes):

d=$(mktemp -d) || exit 1
cp arp_ndisc_untracked_subnets.sh "$d/test.sh" || exit 1
cd "$d" || exit 1
printf '%s\n' 'ksft_skip=4' 'ksft_fail=1' 'EXIT_STATUS=0' \
    'setup_ns(){ :; }' 'cleanup_ns(){ :; }' \
    'slowwait_for_counter(){ :; }' >lib.sh
printf '#!/bin/bash\n[ "${0##*/}" = id ] && echo 0; exit 0\n' >mock
chmod +x mock
for cmd in id ip arping tcpdump tc; do ln -s mock "$cmd"; done
PATH="$PWD" /bin/bash test.sh; echo "rc=$?"

Both versions print four FAIL results; the original exits 0 and the
patched script exits 1. Running both under the unmodified kselftest
runner with the same doubles also yielded `ok` before the fix and
`not ok` after it. ChatGPT Dot assisted in preparing the fix, test
fixtures and changelog. Live network namespace tests were not run.

Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")
Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
---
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
